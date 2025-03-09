import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponseDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/SelectBranchView/SelectBranchView.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/ForgotPasswordNewPin.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/bloc/ForgotPasswordBloc.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/bloc/ForgotPasswordEvent.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/bloc/ForgotPasswordState.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/model/ForgotPasswordPojo.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/model/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/repository/ForgotPasswordRepository.dart';
import 'package:mbank_app_flutter/ui/authentication/otpVerificationView/OtpVerificationView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiBlocProvider(
            providers: [
              RepositoryProvider(create: (context) => ForgotPasswordRepository()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<ForgotPasswordBloc>(create: (context) => ForgotPasswordBloc(repository: context.read<ForgotPasswordRepository>()))
              ],
              child: const ForgotPasswordView(),
            )),
      ),
    );
  }
}

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final mobileNumberController = TextEditingController();
  final accountNumberController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final mobileNumberKey = GlobalKey<FormFieldState>();
  final accountNumberKey = GlobalKey<FormFieldState>();

  late AppLocalizations localizations;

  CoopBranchResponseDetails? selectedBranch;
  String? otp;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Container(
      color: Palette.getBackgroundColorWithOpacity(),
      child: Stack(
        children: [
          CurvedToolBar(titleName: localizations.forgotPassword),
          Padding(
            padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, bottom: halfPadding, top: curvedToolbarBottomMargin),
            child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: BlocListener<ForgotPasswordBloc, GlobalApiResponseState>(
                    listener: (context, state) {
                      if (state.status == GlobalApiStatus.loading) {
                        LoadingDialog.show(context, key: UniqueKey());
                      } else if (state.status == GlobalApiStatus.completed) {
                        LoadingDialog.hide(context);
                        if (state is ForgotPasswordOtpRequestSuccessState) {
                          OtpRequestResponse response = state.data;
                          navigateToVerificationView();
                        } else if (state is VerifyOtpSuccessState) {
                          Toastutils.showToast(localizations.otpVerified);
                          navigateToNewMPinView();
                        }
                      } else if (state.status == GlobalApiStatus.error) {
                        LoadingDialog.hide(context);
                        if (state.exception != null) {
                          ErrorHandler.handleError(state.exception!);
                        }
                      }
                    },
                    child: inputForm(),
                  ),
                )),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    mobileNumberController.dispose();
    accountNumberController.dispose();
    super.dispose();
  }

  Widget inputForm() {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.mPinResetDesc,
            style: regularTextStyle(Palette.textColor, true),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: margin),
          mobileNumberField(),
          const SizedBox(height: margin),
          accountNumberField(),
          const SizedBox(height: margin),
          selectBranchField(),
          const SizedBox(height: margin),
          proceedBtn(),
        ],
      ),
    );
  }

  Widget mobileNumberField() {
    return AppTextField(
      label: localizations.mobileNumber,
      keyboardType: TextInputType.number,
      controller: mobileNumberController,
      maxLines: 1,
      key: mobileNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.mobileNumber;
        }
        return null;
      },
    );
  }

  Widget accountNumberField() {
    return AppTextField(
      label: localizations.accountNumber,
      keyboardType: TextInputType.text,
      controller: accountNumberController,
      maxLines: 1,
      key: accountNumberKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.accountNumberIsRequired;
        }
        return null;
      },
    );
  }

  Widget selectBranchField() {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => SelectBranchView(
                  bankBranchDetails: branchSelected,
                )));
      },
      child: AppSpinner(title: selectedBranch?.name ?? "Select Branch"),
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            ForgotPasswordPojo pojo = ForgotPasswordPojo(
                mobileNumberController.text.toString(), (selectedBranch?.branchCode ?? " ") + accountNumberController.text.toString());
            /**
             * requesting otp
             */
            context.read<ForgotPasswordBloc>().add(ForgotPasswordOtpRequestEvent(pojo));
          }
        });
  }

  //branch selected from on click in branch field
  branchSelected(CoopBranchResponseDetails data) {
    setState(() {
      selectedBranch = data;
    });
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    if (selectedBranch == null) {
      Toastutils.showToast("Please select branch");
      return false;
    }
    return true;
  }

  void navigateToVerificationView() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpVerificationView(
          onOtpVerified: (otp) {
            this.otp = otp;
            proceedToVerification(otp);
          },
        ),
      ),
    );
  }

  void proceedToVerification(String otp) {
    context.read<ForgotPasswordBloc>().add(VerifyOtpRequestEvent(mobileNumberController.text.toString(), otp));
  }

  void navigateToNewMPinView() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ForgotPasswordNewPin(
          mobileNumber: mobileNumberController.text.toString(),
          otp: otp ?? "",
        ),
      ),
    );
  }
}

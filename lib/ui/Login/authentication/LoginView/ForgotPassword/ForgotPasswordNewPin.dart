import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/LoadingDialog.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/bloc/ForgotPasswordBloc.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/bloc/ForgotPasswordEvent.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/bloc/ForgotPasswordState.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/repository/ForgotPasswordRepository.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/LoginScreen.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/otpVerificationView/OtpVerificationView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

class ForgotPasswordNewPin extends StatefulWidget {
  final String mobileNumber;
  final String otp;

  const ForgotPasswordNewPin({Key? key, required this.mobileNumber, required this.otp}) : super(key: key);

  @override
  State<ForgotPasswordNewPin> createState() => _ForgotPasswordNewPinState();
}

class _ForgotPasswordNewPinState extends State<ForgotPasswordNewPin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiBlocProvider(
            providers: [RepositoryProvider(create: (context) => ForgotPasswordRepository())],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<ForgotPasswordBloc>(create: (context) => ForgotPasswordBloc(repository: context.read<ForgotPasswordRepository>()))
              ],
              child: ForgotPasswordView(mobileNumber: widget.mobileNumber, otp: widget.otp),
            )),
      ),
    );
  }
}

class ForgotPasswordView extends StatefulWidget {
  final String mobileNumber;
  final String otp;

  const ForgotPasswordView({Key? key, required this.mobileNumber, required this.otp}) : super(key: key);

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final newPinController = TextEditingController();
  final confirmPinController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final newPinKey = GlobalKey<FormFieldState>();
  final confirmPinKey = GlobalKey<FormFieldState>();

  late AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Container(
      color: Palette.getBackgroundColorWithOpacity(),
      child: Stack(
        children: [
          CurvedToolBar(titleName: localizations.changePassword),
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
                        if (state is SetNewMPinSuccessState) {
                          Toastutils.showToast(localizations.mPinChangedMsg);
                          navigateToLoginView();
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
    newPinController.dispose();
    confirmPinController.dispose();
    super.dispose();
  }

  Widget inputForm() {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: margin),
          Text(
            textAlign: TextAlign.center,
            localizations.mPinLengthMsg,
            style: regularTextStyle(Palette.textColor, true),
          ),
          const SizedBox(height: margin),
          newPinField(),
          const SizedBox(height: margin),
          confirmPinField(),
          const SizedBox(height: margin),
          proceedBtn(),
        ],
      ),
    );
  }

  Widget newPinField() {
    return AppTextField(
      label: localizations.enterYourNewPin,
      keyboardType: TextInputType.number,
      controller: newPinController,
      maxLines: 1,
      key: newPinKey,
      onChanged: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return localizations.newPinIsRequired;
        } else if (value.length < 4 || value.length > 6) {
          return localizations.mPinLengthWarning;
        }
        return null;
      },
    );
  }

  Widget confirmPinField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          label: localizations.reTypeYourNewPin,
          keyboardType: TextInputType.text,
          controller: confirmPinController,
          maxLines: 1,
          key: confirmPinKey,
          onChanged: (value) {},
          validator: (value) {
            if (value == null || value.isEmpty) {
              return localizations.confirmPinIsRequired;
            } else if (value != newPinController.text.toString()) {
              return localizations.mPinDoesntMatchWithNewPin;
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: localizations.proceed,
        onPressed: () {
          if (validateData()) {
            //set new mPin api request
            context.read<ForgotPasswordBloc>().add(SetNewMPinRequestEvent(widget.mobileNumber, widget.otp, newPinController.text.toString()));
          }
        });
  }

  bool validateData() {
    if (!formKey.currentState!.validate()) {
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
            proceedToVerification(otp);
          },
        ),
      ),
    );
  }

  void proceedToVerification(String otp) {
    context.read<ForgotPasswordBloc>().add(VerifyOtpRequestEvent(newPinController.text.toString(), otp));
  }

  void navigateToLoginView() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false, // Clears all previous routes
    );
  }
}

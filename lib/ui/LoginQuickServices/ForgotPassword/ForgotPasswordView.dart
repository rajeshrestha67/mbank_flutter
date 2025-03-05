import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponseDetails.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/SelectBranchView/SelectBranchView.dart';
import 'package:mbank_app_flutter/ui/authentication/otpVerificationView/OtpVerificationView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/custom/spinner/AppSpinner.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final mobileNumberController = TextEditingController();
  final accountNumberController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final mobileNumberKey = GlobalKey<FormFieldState>();
  final accountNumberKey = GlobalKey<FormFieldState>();

  final selectBranchController = TextEditingController();
  bool emailError = false;
  String emailValue = '';

  late AppLocalizations localizations;

  CoopBranchResponseDetails? selectedBranch;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          child: Stack(
            children: [
              CurvedToolBar(titleName: localizations.forgotPassword),
              Padding(
                padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, bottom: halfPadding, top: curvedToolbarBottomMargin),
                child: inputForm(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget inputForm() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Container(
        decoration: BoxDecoration(
            color: Palette.white,
            borderRadius: BorderRadius.circular(15.0),
            boxShadow: const [BoxShadow(spreadRadius: 3, blurRadius: 3, color: Colors.black12)]),
        child: Padding(
          padding: const EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                localizations.mPinResetDesc,
                style: regularTextStyle(Palette.textColor, true),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: halfMargin),
              mobileNumberField(),
              const SizedBox(height: halfMargin),
              accountNumberField(),
              const SizedBox(height: halfMargin),
              selectBranchField(),
              const SizedBox(height: 8),
              proceedBtn(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mobileNumberField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: AppTextField(
        label: localizations.mobileNumber,
        keyboardType: TextInputType.text,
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
      ),
    );
  }

  Widget accountNumberField() {
    return Padding(
      padding: const EdgeInsets.all(halfMargin),
      child: AppTextField(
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
      ),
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
      child: Column(
        children: [
          const SizedBox(height: margin),
          AppSpinner(title: selectedBranch?.name ?? "Select Branch"),
        ],
      ),
    );
  }

  Widget proceedBtn() {
    return AppButton(
        text: "Proceed",
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OtpVerificationView(
                onOtpVerified: (otp) {
                  print(otp);
                },
              ),
            ),
          );
        });
  }

  //branch selected from on click in branch field
  branchSelected(CoopBranchResponseDetails data) {
    setState(() {
      selectedBranch = data;
    });
  }

  void proceed(String otp) {
    Toastutils.showToast(otp);
  }
}

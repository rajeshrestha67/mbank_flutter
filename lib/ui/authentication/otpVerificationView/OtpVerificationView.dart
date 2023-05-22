import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

import '../../../configs/Palette.dart';
import '../../../support/utils/AssetsManager.dart';

class OtpVerificationView extends StatelessWidget {
  const OtpVerificationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.backgroundColor,
          child: Column(
            children: [
              Image.asset('${AssetsManager.getAssetFilePath()}img_bank_banner.png',
                  height: 56, width: width),
              const SizedBox(height: 50),
              codeInputView(context),
              resendOtpView(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget codeInputView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Dimens.padding),
      child: Container(
        width: MediaQuery.of(context).size.width,
        child: Card(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12))),
          child: Padding(
            padding: const EdgeInsets.all(Dimens.padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/icons/ic_verify.png',
                  height: 80,
                  width: 80,
                  color: Palette.verifiedColor,
                ),
                const SizedBox(
                  height: Dimens.margin,
                ),
                const Text(
                  Strings.verifyYourNumber,
                  style: TextStyle(
                    color: Palette.black,
                    fontSize: Dimens.regularTextSize,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(Dimens.padding),
                  child: Text(
                    Strings.enterVerificationCodeMsg,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Palette.black,
                      fontSize: Dimens.regularTextSize,
                    ),
                  ),
                ),
                const Text(
                  Strings.verificationCode,
                  style: TextStyle(
                    color: Palette.green,
                    fontSize: Dimens.regularTextSize,
                  ),
                ),
                const SizedBox(height: Dimens.margin),
                otpCodeField(),
                const SizedBox(height: Dimens.margin),
                verifyButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget otpCodeField() {
    return TextField(
      decoration: InputDecoration(
          fillColor: Palette.editTextBgColor,
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
                color: Palette.editTextStrokeColor, width: 0.6),
            borderRadius: BorderRadius.circular(Dimens.txtFieldCornerRadius),
          ),
          focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                  color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(Dimens.txtFieldCornerRadius))),
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
    );
  }

  Widget verifyButton() {
    return TextButton(
      child: const Text(
        Strings.verify,
        style: TextStyle(color: Palette.white),
      ),
      style: TextButton.styleFrom(
          backgroundColor: Palette.green,
          // primary: Palette.white,
          minimumSize: const Size.fromHeight(60),
          shape: const RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(Dimens.buttonCornerRadius)),
          )),
      onPressed: () {},
    );
  }
}

Widget resendOtpView(BuildContext context) {
  return Padding(
    padding: EdgeInsets.all(Dimens.padding),
    child: Column(
      children: const [
        SizedBox(height: Dimens.margin),
        Text(
          Strings.resend_sms_info,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Palette.black,
            fontSize: Dimens.regularTextSize,
          ),
        ),
        SizedBox(height: Dimens.margin),
        Text(
          Strings.resend_verification_pin,
          style: TextStyle(
            color: Palette.green,
            fontSize: Dimens.mediumTextSize,
          ),
        ),
      ],
    ),
  );
}

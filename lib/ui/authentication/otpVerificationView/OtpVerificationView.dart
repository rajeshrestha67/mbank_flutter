import 'package:flutter/material.dart';
import '../../../configs/Dimens.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
      padding: const EdgeInsets.all(padding),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Card(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12))),
          child: Padding(
            padding: const EdgeInsets.all(padding),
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
                  height: margin,
                ),
                Text(
                  AppLocalizations.of(context)!.verifyYourNumber,
                  style: const TextStyle(
                    color: Palette.black,
                    fontSize: regularTextSize,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(padding),
                  child: Text(
                    AppLocalizations.of(context)!.enterVerificationCodeMsg,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Palette.black,
                      fontSize: regularTextSize,
                    ),
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.verificationCode,
                  style: const TextStyle(
                    color: Palette.green,
                    fontSize: regularTextSize,
                  ),
                ),
                const SizedBox(height: margin),
                otpCodeField(),
                const SizedBox(height: margin),
                verifyButton(context),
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
            borderRadius: BorderRadius.circular(txtFieldCornerRadius),
          ),
          focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                  color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(txtFieldCornerRadius))),
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
    );
  }

  Widget verifyButton(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
          backgroundColor: Palette.green,
          // primary: Palette.white,
          minimumSize: const Size.fromHeight(60),
          shape: const RoundedRectangleBorder(
            borderRadius:
                BorderRadius.all(Radius.circular(buttonCornerRadius)),
          )),
      onPressed: () {},
      child: Text(
        AppLocalizations.of(context)!.verify,
        style: const TextStyle(color: Palette.white),
      ),
    );
  }
}

Widget resendOtpView(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(padding),
    child: Column(
      children: [
        const SizedBox(height: margin),
        Text(
          AppLocalizations.of(context)!.resend_sms_info,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Palette.black,
            fontSize: regularTextSize,
          ),
        ),
        const SizedBox(height: margin),
        Text(
          AppLocalizations.of(context)!.resend_verification_pin,
          style: const TextStyle(
            color: Palette.green,
            fontSize: mediumTextSize,
          ),
        ),
      ],
    ),
  );
}

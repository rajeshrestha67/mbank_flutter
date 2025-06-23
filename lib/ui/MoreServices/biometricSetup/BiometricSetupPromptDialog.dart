import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/BiometricUtils.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'BiometricSetupView.dart';

class BiometricSetupPromptDialog extends StatefulWidget {
  const BiometricSetupPromptDialog({Key? key}) : super(key: key);

  @override
  _BiometricSetupPromptDialogState createState() =>
      _BiometricSetupPromptDialogState();
}

class _BiometricSetupPromptDialogState
    extends State<BiometricSetupPromptDialog> {
  bool rememberChecked = false;
  String biometricTag = 'none';
  bool rememberMe = false;

  @override
  void initState() {
    super.initState();
    initBiometricTag();
  }

  void loginRemember(bool value) {
    setState(() {
      rememberChecked = value;
      rememberMe = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              lockSetupView(),
              fingerprintAndPinView(),
              const SizedBox(
                height: 20,
              ),
              loginRememberCheckBox(),
              const SizedBox(
                height: 10,
              ),
              backTextView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget lockSetupView() {
    return Column(
      children: [
        const SizedBox(height: 40),
        Center(
          child: Image.asset(
            'assets/icons/ic_shield_lock.png',
            height: 50,
            width: 50,
          ),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text(
            Strings.lockSetUp,
            style: TextStyle(
              color: Palette.black,
              fontSize: 18,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
        const SizedBox(height: 10),
         Padding(
          padding: EdgeInsets.all(8.0),
          child: Center(
            child: Text(biometricTag == 'face'
                  ? Strings.lockSetUpFaceIdDescription
                  : Strings.lockSetUpFingerprintDescription,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Palette.textColor,
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 40,
        ),
      ],
    );
  }

  Widget fingerprintAndPinView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        fingerprintIconView(),
        const SizedBox(width: 60),
        pinIconView(),
      ],
    );
  }

  Widget fingerprintIconView() {
    return GestureDetector(
      onTap: () async {
        Navigator.of(context).pop();
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const BiometricSetupView()));
      },
      child: Center(
        child: Column(
          children: [
            Image.asset(
              biometricTag == 'face'
                  ? 'assets/icons/ic_FaceId.png'
                  : 'assets/icons/ic_fingerprint_android.png',
              height: 60,
              width: 60,
              color: Palette.primaryColor,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(biometricTag == 'face'
                ? Strings.faceId
                : Strings.fingerPrint,
              style: TextStyle(
                color: Palette.textColor,
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget pinIconView() {
    return GestureDetector(
      onTap: () {
        setState(() {
          SharedPreferenceManager.setFingerPrintDialog(true);
          SharedPreferenceManager.setFingerPrintLoginEnableClicked(false);
          SharedPreferenceManager.setFingerPrintPaymentEnableClicked(false);
          Navigator.of(context).pop();
        });
      },
      child: Center(
        child: Column(
          children: [
            Image.asset(
              'assets/icons/ic_pin_lock.png',
              height: 60,
              width: 60,
              color: Palette.primaryColor,
            ),
            const SizedBox(
              height: 10,
            ),
            const Text(
              Strings.pinLock,
              style: TextStyle(
                color: Palette.textColor,
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget loginRememberCheckBox() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Checkbox(
          checkColor: Colors.white,
          value: rememberMe,
          onChanged: (bool? value) {
            setState(() {
              loginRemember(value ?? false);
              if (rememberMe) {
                SharedPreferenceManager.setShowBioMetricFingerPrintDialog(
                    false);
                SharedPreferenceManager.setFingerPrintLoginEnableClicked(true);
              } else {
                SharedPreferenceManager.setShowBioMetricFingerPrintDialog(true);
                SharedPreferenceManager.setFingerPrintLoginEnableClicked(false);
              }
            });
          },
        ),
        const Text(
          Strings.remindInNextLogin,
          style: TextStyle(
              color: Palette.textColor,
              fontSize: 12,
              fontWeight: FontWeight.normal),
        ),
      ],
    );
  }

  Widget backTextView() {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.arrow_back_ios_new,
            size: 20,
          ),
          Text(
            Strings.back,
          )
        ],
      ),
    );
  }
  void initBiometricTag() async {
    final localAuth = LocalAuthentication();
    final tag = await localAuth.getBiometricTag();
    setState(() {
      biometricTag = tag;
    });
  }
}

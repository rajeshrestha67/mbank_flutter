import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/BiometricUtils.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/Utils.dart';

class BiometricEnableForLoginAndTransaction extends StatefulWidget {
  const BiometricEnableForLoginAndTransaction({Key? key}) : super(key: key);

  @override
  State<BiometricEnableForLoginAndTransaction> createState() =>
      _BiometricEnableForLoginAndTransactionState();
}

class _BiometricEnableForLoginAndTransactionState
    extends State<BiometricEnableForLoginAndTransaction> {
  bool loginCheckBox = false;
  bool paymentCheckBox = false;
  bool isLoginChecked = false;
  bool isPaymentChecked = false;

  String biometricTag = 'none';

  @override
  void initState() {
    super.initState();
    initBiometricTag();
    checkAuthIsEnabled();
  }
  void initBiometricTag() async {
    final localAuth = LocalAuthentication();
    final tag = await localAuth.getBiometricTag();
    setState(() {
      biometricTag = tag;
    });
  }

  void checkAuthIsEnabled() async {
    bool loginCheckEnable = await SharedPreferenceManager.getFingerPrintLoginEnableClicked();
    bool checkPaymentEnable = await SharedPreferenceManager.getFingerPrintPaymentEnableClicked();
    setState(()  {
      loginCheckBox = loginCheckEnable;
      paymentCheckBox = checkPaymentEnable;
    });
  }

  void updatePaymentStatus(bool value) {
    setState(() {
      paymentCheckBox = value;
      isPaymentChecked = value;
    });
  }

  void updateLoginStatus(bool value) {
    setState(() {
      loginCheckBox = value;
      isLoginChecked = value;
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                height: 30,
              ),
              Text(
                biometricTag == 'face'
                ? Strings.faceIdEnable
                : Strings.fingerPrintEnable,
                style: const TextStyle(
                    color: Palette.black,
                    fontWeight: FontWeight.normal,
                    fontSize: 20),
              ),
              const SizedBox(
                height: 30,
              ),
              Image.asset(
                biometricTag == 'face'
                    ? 'assets/icons/ic_FaceId.png'
                    : 'assets/icons/ic_fingerprint.png',
                height: 80,
                width: 80,
                color: Palette.primaryColor,
              ),
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        checkColor: Colors.white,
                        value: loginCheckBox,
                        onChanged: (bool? value) {
                          setState(() {
                            updateLoginStatus(value ?? false);

                            if (isLoginChecked) {
                              SharedPreferenceManager
                                  .setShowBioMetricFingerPrintDialog(false);
                              SharedPreferenceManager
                                  .setFingerPrintLoginEnableClicked(true);
                            } else {
                              SharedPreferenceManager
                                  .setShowBioMetricFingerPrintDialog(true);
                              SharedPreferenceManager
                                  .setFingerPrintLoginEnableClicked(false);
                            }
                          });
                        },
                      ),
                      Text(
                        biometricTag == 'face'
                        ? Strings.faceIdEnableForLogin
                        : Strings.fingerPrintEnableForLogin,
                        style: const TextStyle(
                            color: Palette.textColor,
                            fontSize: 12,
                            fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        checkColor: Colors.white,
                        value: paymentCheckBox,
                        onChanged: (bool? value) {
                          setState(() {
                            updatePaymentStatus(value ?? false);
                            if (isPaymentChecked) {
                              SharedPreferenceManager
                                  .setShowBioMetricFingerPrintDialog(false);
                              SharedPreferenceManager
                                  .setFingerPrintPaymentEnableClicked(true);
                            } else {
                              SharedPreferenceManager
                                  .setShowBioMetricFingerPrintDialog(true);
                              SharedPreferenceManager
                                  .setFingerPrintPaymentEnableClicked(false);
                            }
                          });
                        },
                      ),
                      Text(
                        biometricTag == 'face'
                            ? Strings.faceIdEnableForPayment
                            : Strings.fingerPrintEnableForPayment,
                        style: const TextStyle(
                          color: Palette.textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: () {
                  // Navigator.of(context).pop();
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 40,
                    width: double.infinity,
                    decoration:  BoxDecoration(
                        color: Palette.primaryColor,
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                    child: const Center(
                      child: Text(
                        Strings.confirm,
                        style: TextStyle(
                            color: Palette.white,
                            fontSize: 14,
                            fontWeight: FontWeight.normal),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: padding,)
            ],
          ),
        ));
  }
}

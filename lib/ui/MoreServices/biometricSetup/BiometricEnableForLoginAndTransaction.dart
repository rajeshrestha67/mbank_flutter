import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';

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

  @override
  void initState() {
    super.initState();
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
    return Dialog.fullscreen(
        child: Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius)),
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
            const Text(
              Strings.fingerPrintEnable,
              style: TextStyle(
                  color: Palette.black,
                  fontWeight: FontWeight.normal,
                  fontSize: 20),
            ),
            const SizedBox(
              height: 30,
            ),
            Image.asset(
              'assets/icons/ic_fingerprint.png',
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
                    const Text(
                      Strings.fingerPrintEnableForLogin,
                      style: TextStyle(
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
                    const Text(
                      Strings.fingerPrintEnableForPayment,
                      style: TextStyle(
                          color: Palette.textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.normal),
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
                Navigator.of(context).pop();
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
            )
          ],
        ),
      ),
    ));
  }
}

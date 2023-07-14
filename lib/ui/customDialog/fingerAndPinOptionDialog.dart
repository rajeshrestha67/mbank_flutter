import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';

class ShowFingerprintDialog extends StatefulWidget {
  const ShowFingerprintDialog({Key? key}) : super(key: key);

  @override
  _ShowFingerprintDialogState createState() => _ShowFingerprintDialogState();
}

class _ShowFingerprintDialogState extends State<ShowFingerprintDialog> {
  bool rememberChecked = false;

  bool rememberMe = false;

  void showFingerPrintScan(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const ShowAuthenticateDialog();
      },
    );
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
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: Center(
            child: Text(
              Strings.lockSetUpDescription,
              textAlign: TextAlign.center,
              style: TextStyle(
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

        const SizedBox(
          width: 60,
        ),
        pinIconView(),

      ],
    );

  }
  Widget fingerprintIconView(){
    return GestureDetector(
      onTap: () async {
        Navigator.of(context).pop();
        showFingerPrintScan(context);
      },
      child: Center(
        child: Column(
          children: [
            Image.asset(
              'assets/icons/ic_fingerprint.png',
              height: 60,
              width: 60,
              color: Palette.primaryColor,
            ),
            const SizedBox(
              height: 10,
            ),
            const Text(
              Strings.fingerPrint,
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
  Widget pinIconView(){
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
                SharedPreferenceManager.setShowBioMetricFingerPrintDialog(false);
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
}







class FingerPrintEnableDialog extends StatefulWidget {
  const FingerPrintEnableDialog({Key? key}) : super(key: key);

  @override
  State<FingerPrintEnableDialog> createState() =>
      _FingerPrintEnableDialogState();
}

class _FingerPrintEnableDialogState extends State<FingerPrintEnableDialog> {
  bool loginCheckBox = false;
  bool paymentCheckBox = false;
  bool isLoginChecked = false;
  bool isPaymentChecked = false;
  String mPin = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   // mPin = SharedPreferenceManager.getMpin().toString();
    mPin =" SharedPreferenceManager.getMpin().toString()";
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Checkbox(
                checkColor: Colors.white,
                value: loginCheckBox,
                onChanged: (bool? value) {
                  setState(() {
                    updateLoginStatus(value ?? false);

                    if (isLoginChecked) {
                      SharedPreferenceManager.setShowBioMetricFingerPrintDialog(false);
                      SharedPreferenceManager.setFingerPrintLoginEnableClicked(
                          true);

                    } else {
                      SharedPreferenceManager.setShowBioMetricFingerPrintDialog(true);
                      SharedPreferenceManager.setFingerPrintLoginEnableClicked(
                          false);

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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Checkbox(
                checkColor: Colors.white,
                value: paymentCheckBox,
                onChanged: (bool? value) {
                  setState(() {
                    updatePaymentStatus(value ?? false);
                    if (isPaymentChecked) {
                      SharedPreferenceManager.setShowBioMetricFingerPrintDialog(false);
                      SharedPreferenceManager.setFingerPrintPaymentEnableClicked(true);
                    } else {
                      SharedPreferenceManager.setShowBioMetricFingerPrintDialog(true);
                      SharedPreferenceManager.setFingerPrintPaymentEnableClicked(false);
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
                decoration: const BoxDecoration(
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
    ));
  }
}

class ShowAuthenticateDialog extends StatefulWidget {
  const ShowAuthenticateDialog({Key? key}) : super(key: key);

  @override
  State<ShowAuthenticateDialog> createState() => _ShowAuthenticateDialogState();
}

class _ShowAuthenticateDialogState extends State<ShowAuthenticateDialog> {
  final LocalAuthentication _localAuthentication = LocalAuthentication();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    authenticate();
  }

  Future<void> authenticate() async {
    bool canCheckBiometrics = await _localAuthentication.canCheckBiometrics;
    if (canCheckBiometrics) {
      try {
        bool isAuthenticated = await _localAuthentication.authenticate(
          localizedReason: 'Please authenticate to access the app',
            options: const AuthenticationOptions(useErrorDialogs: false)

        );
        if (isAuthenticated) {
          Navigator.of(context).pop();
          //
          //   // Fingerprint authentication successful, show next dialog
          fingerAuthDialog(context);
        } else {
          // Fingerprint authentication failed
          // Handle accordingly
        }
      } catch (e) {
        // Handle any exceptions or errors
      }
    } else {
      // Device doesn't support fingerprint authentication
    }
  }

  void fingerAuthDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const FingerPrintEnableDialog();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
        child: Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Column(
        children: [
          const SizedBox(
            height: 40,
          ),
          const Text(
            Strings.fingerPrintSetUp,
            style: TextStyle(
                color: Palette.black,
                fontWeight: FontWeight.normal,
                fontSize: 20),
          ),
          const SizedBox(
            height: 10,
          ),
          const Text(
            Strings.fingerPrintTouchDescription,
            style: TextStyle(
                color: Palette.black,
                fontWeight: FontWeight.normal,
                fontSize: 14),
          ),
          const SizedBox(
            height: 50,
          ),
          GestureDetector(
            onTap: (){authenticate();},
            child: Image.asset(
              'assets/icons/ic_fingerprint.png',
              height: 80,
              width: 80,
              color: Palette.grey,
            ),
          ),
          const SizedBox(
            height: 50,
          ),
          GestureDetector(
            onTap: (){
              Navigator.of(context).pop();
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.arrow_back_ios_new,
                  size: 20,
                  color: Palette.grey,
                ),
                Text(
                  Strings.back,
                  style: TextStyle(color: Palette.grey),
                )
              ],
            ),
          )
        ],
      ),
    ));
  }
}

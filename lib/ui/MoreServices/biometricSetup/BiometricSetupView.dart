import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'BiometricEnableForLoginAndTransaction.dart';

class BiometricSetupView extends StatefulWidget {
  const BiometricSetupView({Key? key}) : super(key: key);

  @override
  State<BiometricSetupView> createState() => _BiometricSetupViewState();
}

class _BiometricSetupViewState extends State<BiometricSetupView> {
  final LocalAuthentication _localAuthentication = LocalAuthentication();

  @override
  void initState() {
    super.initState();
    authenticate();
  }

  Future<void> authenticate() async {
    bool canCheckBiometrics = await _localAuthentication.canCheckBiometrics;
    if (canCheckBiometrics) {
      try {
        bool isAuthenticated = await _localAuthentication.authenticate(
            //authMessages: "Biometric Setup",
            localizedReason: 'Enable biometrics for login and transaction',
            options: const AuthenticationOptions(
                useErrorDialogs: false, biometricOnly: true));
        if (isAuthenticated) {
          Navigator.of(context).pop();

          /// Fingerprint authentication successful, show next dialog
          biometricEnableForLoginAndTransactionPrompt(context);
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

  void biometricEnableForLoginAndTransactionPrompt(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const BiometricEnableForLoginAndTransaction();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
              onTap: () {
                authenticate();
              },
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
              onTap: () {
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
      ),
    );
  }
}

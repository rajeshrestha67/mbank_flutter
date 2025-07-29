import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/BiometricUtils.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'BiometricEnableForLoginAndTransaction.dart';

class BiometricSetupView extends StatefulWidget {
  const BiometricSetupView({Key? key}) : super(key: key);

  @override
  State<BiometricSetupView> createState() => _BiometricSetupViewState();
}

class _BiometricSetupViewState extends State<BiometricSetupView> {
  final LocalAuthentication _localAuthentication = LocalAuthentication();
  String biometricTag = 'none';

  @override
  void initState() {
    super.initState();
    authenticate();
    initBiometricTag();
  }
  void initBiometricTag() async {
    final localAuth = LocalAuthentication();
    final tag = await localAuth.getBiometricTag();
    setState(() {
      biometricTag = tag;
    });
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
          // Navigator.of(context).pop();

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
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: ""),
            Padding(
              padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: SingleChildScrollView(
                  child: Card(
                    color: context.surfaceColor,
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 40,
                        ),
                         Text(
                           biometricTag == 'face'
                           ? Strings.faceIdSetUp
                           : Strings.fingerPrintSetUp,
                          style: const TextStyle(
                              color: Palette.black,
                              fontWeight: FontWeight.normal,
                              fontSize: 20),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          biometricTag == 'face'
                          ? Strings.faceIdTouchDescription
                          : Strings.fingerPrintTouchDescription,
                          style: const TextStyle(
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
                            biometricTag == 'face'
                                ? 'assets/icons/ic_FaceId.png'
                                : 'assets/icons/ic_fingerprint.png',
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
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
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
                        ),
                        const SizedBox(
                          height: 50,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

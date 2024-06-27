import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';
import '../biometricSetup/BiometricSetupPromptDialog.dart';
import '../custom/appToolbar/CurveToolbar.dart';

class PaymentOptionView extends StatefulWidget {
  const PaymentOptionView({Key? key}) : super(key: key);

  @override
  State<PaymentOptionView> createState() => _PaymentOptionViewState();
}

class _PaymentOptionViewState extends State<PaymentOptionView>
    with WidgetsBindingObserver {
  final LocalAuthentication _localAuth = LocalAuthentication();
  String saveMpin = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void _showCustomDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const BiometricSetupPromptDialog();
      },
    );
  }

  void mPinReceived(String data) {
    setState(() {
      saveMpin = data;
      print('sucessfull mpin $saveMpin');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Container(
          color: Palette.primaryColor.withOpacity(0.1),
          child: Column(
            children: [
              const CurveToolBar(),
              const SizedBox(
                height: 40,
              ),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(left: 10.0, right: 10.0),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(8))),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      GestureDetector(
                        onTap: () {
                          authenticate();
                        },
                        child: Column(
                          children: [
                            Center(
                              child: Container(
                                width: 100,
                                height: 100,
                                decoration:  BoxDecoration(
                                    color: Palette.primaryColor,
                                    shape: BoxShape.circle),
                                child: Center(
                                    child: Image.asset(
                                  'assets/icons/ic_fingerprint.png',
                                  width: 50,
                                  height: 50,
                                  color: Palette.white,
                                )),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            const Padding(
                              padding: EdgeInsets.only(
                                  left: 12.0, right: 12.0, top: 10, bottom: 10),
                              child: Center(
                                child: Text(
                                  Strings.fingerprintOnTapDescription,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: Palette.textColor,
                                      fontSize: 12,
                                      fontFamily: Strings.fontFamily,

                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                          ],
                        ),
                      ),
                      useMpin(),
                      const SizedBox(
                        height: 40,
                      ),
                      Center(
                        child: GestureDetector(
                            onTap: () {
                              _showCustomDialog(context);
                            },
                            child: const Text(
                              Strings.back,
                              style: TextStyle(
                                  color: Palette.textColor,
                                  fontSize: 12,
                                  fontFamily: Strings.fontFamily,

                                  fontWeight: FontWeight.normal),
                            )),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget useMpin() {
    return GestureDetector(
      onTap: () {
        // Navigator.push(context,MaterialPageRoute(builder: (context)=> PaymentAuthenticationView(onDataSave: mPinReceived,)));
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children:  [
          Center(
              child: Icon(
            Icons.dialpad,
            color: Palette.primaryColor,
            size: 20,
          )),
          const SizedBox(
            width: 10,
          ),
          Center(
            child: Text(
              Strings.useMpin,
              style: TextStyle(
                  color: Palette.primaryColor,
                  fontSize: 14,
                  fontFamily: Strings.fontFamily,

                  fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }

  Future<void> authenticate() async {
    bool authenticated = false;
    try {
      authenticated = await _localAuth.authenticate(
        localizedReason:
            'Authenticate to proceed', // Reason for fingerprint authentication
        // Show authentication dialog until success or user cancels
      );
    } catch (e) {
      print('Error: $e');
    }

    if (authenticated) {
      // Fingerprint authentication successful, perform desired action
      print('Fingerprint authentication successful');
    } else {
      // Fingerprint authentication failed
      print('Fingerprint authentication failed');
    }
  }
}

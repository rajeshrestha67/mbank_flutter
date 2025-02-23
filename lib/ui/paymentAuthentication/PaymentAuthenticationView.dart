import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PaymentAuthenticationView extends StatefulWidget {
  final Function(String) mPinResult;

  const PaymentAuthenticationView({Key? key, required this.mPinResult})
      : super(key: key);

  @override
  _PaymentAuthenticationViewState createState() =>
      _PaymentAuthenticationViewState();
}

class _PaymentAuthenticationViewState extends State<PaymentAuthenticationView> {
  final String TAG = "Authentication";
  List<TextEditingController> controllers =
      List.generate(6, (index) => TextEditingController());

  int pinLength = 0;
  String mPinFromPrefs = "";
  String mPin = '';
  bool _isObscure = false;

  bool biometricEnabledForPayment = false;
  bool showBiometricVerification = false;
  bool showMPinVerificationPrompt = false;

  final LocalAuthentication _localAuth = LocalAuthentication();

  mPinRetriever() async {
    mPin = await SharedPreferenceManager.getMpin();
    setState(() {
      mPinFromPrefs = mPin;
    });
  }

  void checkBiometricEnabled() async {
    bool biometricEnabled =
        await SharedPreferenceManager.getFingerPrintPaymentEnableClicked();
    setState(() {
      biometricEnabledForPayment = biometricEnabled;
      AppLog.e(TAG, "biometric enabled: $biometricEnabled");
      if (biometricEnabled == true) {
        showBiometricVerification = true;
        showMPinVerificationPrompt = true;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    mPinRetriever();
    checkBiometricEnabled();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Confirm Transaction"),
            Padding(
              padding: const EdgeInsets.only(
                  top: curvedToolbarBottomMargin,
                  left: padding,
                  right: padding),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child:
                      (biometricEnabledForPayment && showBiometricVerification)
                          ? biometricAuthenticateView()
                          : mPinView(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// mPin view
  Widget mPinView() {
    return Column(
      children: [
        Padding(
            padding: const EdgeInsets.only(
              top: halfPadding,
              bottom: padding,
            ),
            child: Text("Please enter your transaction pin to proceed",
                style: regularTextStyle(Palette.black, true))),
        pinInputFields(),
        const SizedBox(height: 30),
        keyPadView(),
        const SizedBox(height: 30),
        biometricPromptView(),
        Center(
          child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Text(
                AppLocalizations.of(context)!.back,
                style: regularTextStyle(Palette.textColor, false),
              )),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  void onKeyPressed(String value) {
    if (value == '⌫') {
      if (pinLength > 0) {
        controllers[pinLength - 1].clear();
        setState(() {
          pinLength--;
        });
      }
    } else if (value == 'OK' || value == '✔') {
      if (pinLength >= 4 && pinLength <= 6) {
        String pin = controllers.take(pinLength).map((c) => c.text).join();
        Toastutils.showToast("mPin: $pin");
        AppLog.e(TAG, pin);
      }
    } else {
      if (pinLength < 6) {
        controllers[pinLength].text = value;
        setState(() {
          pinLength++;
        });
      }
    }
  }

  String getCombinedValue() {
    return controllers.map((controller) => controller.text).join();
  }

  Widget buildKey(String label) {
    return GestureDetector(
      onTap: () {
        if (pinLength < mPinFromPrefs.length) {
          onKeyPressed(label);
        } else if (label == "⌫") {
          onKeyPressed(label);
        } else if (label == "✔") {
          //Toastutils.showToast("mPin: ${getCombinedValue()}");
          widget.mPinResult(getCombinedValue());
          Navigator.of(context).pop();
        }
      },
      child: Container(
        width: 100,
        height: 80,
        alignment: Alignment.center,
        child: label == '⌫'
            ? const Icon(Icons.backspace, color: Colors.red)
            : Container(
                color: Colors.transparent,
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: Text(
                    label,
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
                  ),
                ),
              ),
      ),
    );
  }

  Widget keyPadView() {
    List<List<String>> keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['⌫', '0', '✔']
    ];

    return Column(
      children: keys
          .map(
            (row) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: row.map((key) => buildKey(key)).toList(),
            ),
          )
          .toList(),
    );
  }

  Widget pinInputFields() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        /**
         * invisible view to maintain margin on start
         */
        const Visibility(
          visible: false,
          maintainState: true,
          maintainSize: true,
          maintainAnimation: true,
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.visibility),
          ),
        ),
        ...List.generate(
          mPinFromPrefs.length,
          (index) => Expanded(
            child: Container(
              width: 60,
              height: 50,
              margin: EdgeInsets.symmetric(horizontal: 5),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(
                    color: index < pinLength ? Colors.blueAccent : Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                controller: controllers[index],
                enabled: false,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                obscureText: _isObscure,
                decoration: InputDecoration(border: InputBorder.none),
              ),
            ),
          ),
        ),
        GestureDetector(
            onTap: () {
              setState(() {
                _isObscure = !_isObscure;
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(_isObscure ? Icons.visibility_off : Icons.visibility),
            )),
      ],
    );
  }

  /// biometric view

  //biometric view
  Widget biometricAuthenticateView() {
    return Padding(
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
                    decoration: BoxDecoration(
                        color: Palette.primaryColor, shape: BoxShape.circle),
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
                Padding(
                  padding: const EdgeInsets.only(
                      left: 12.0, right: 12.0, top: 10, bottom: 10),
                  child: Center(
                    child: Text(
                      AppLocalizations.of(context)!.fingerprintOnTapDescription,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: Strings.fontFamily,
                          color: Palette.textColor,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
              ],
            ),
          ),
          mPinUsePromptView(),
          const SizedBox(
            height: 40,
          ),
          Center(
            child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Text(
                  AppLocalizations.of(context)!.back,
                  style: regularTextStyle(Palette.textColor, false),
                )),
          ),
          const SizedBox(
            height: 30,
          ),
        ],
      ),
    );
  }

  Widget mPinUsePromptView() {
    return Visibility(
      visible: showMPinVerificationPrompt,
      child: GestureDetector(
        onTap: () {
          setState(() {
            showBiometricVerification = false;
            showMPinVerificationPrompt = true;
          });
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
                child: Icon(
              Icons.dialpad,
              color: Palette.primaryColor,
              size: 25,
            )),
            const SizedBox(
              width: 10,
            ),
            Center(
              child: Text(
                AppLocalizations.of(context)!.useMpin,
                style: TextStyle(
                    color: Palette.primaryColor,
                    fontSize: 14,
                    fontFamily: Strings.fontFamily,
                    fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget biometricPromptView() {
    return Visibility(
      visible: biometricEnabledForPayment ? !showBiometricVerification: false,
      child: GestureDetector(
        onTap: () {
          setState(() {
            showBiometricVerification = true;
            showMPinVerificationPrompt = true;
          });
        },
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                    child: Icon(
                  Icons.fingerprint,
                  color: Palette.primaryColor,
                  size: 30,
                )),
                const SizedBox(
                  width: 10,
                ),
                Center(
                  child: Text(
                    AppLocalizations.of(context)!.useFingerPrint,
                    style: TextStyle(
                        color: Palette.primaryColor,
                        fontSize: 14,
                        fontFamily: Strings.fontFamily,
                        fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 20,
            )
          ],
        ),
      ),
    );
  }

  Future<void> authenticate() async {
    bool authenticated = false;
    try {
      authenticated = await _localAuth.authenticate(
          localizedReason: 'Authenticate to proceed',
          options: const AuthenticationOptions(
              useErrorDialogs: false, biometricOnly: true));
    } catch (e) {
      AppLog.e(TAG, 'Error: $e');
    }

    if (authenticated) {
      if (mPinFromPrefs.isNotEmpty) {
        widget.mPinResult(mPinFromPrefs);
        Navigator.of(context).pop();
      }

      // Fingerprint authentication successful, perform desired action
      AppLog.e(TAG, 'Fingerprint authentication successful');
    } else {
      // Fingerprint authentication failed
      AppLog.e(TAG, 'Fingerprint authentication failed');
    }
  }
}

// import 'package:flutter/material.dart';
// import 'package:local_auth/local_auth.dart';
// import 'package:mbank_app_flutter/configs/Dimens.dart';
// import 'package:mbank_app_flutter/configs/Palette.dart';
// import 'package:mbank_app_flutter/configs/Strings.dart';
// import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
// import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
// import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
// import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
//
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
// const String tag = "PaymentAuthenticationView";
//
// class PaymentAuthenticationView extends StatefulWidget {
//   final Function(String) mPin;
//
//   const PaymentAuthenticationView({Key? key, required this.mPin})
//       : super(key: key);
//
//   @override
//   State<PaymentAuthenticationView> createState() =>
//       _PaymentAuthenticationViewState();
// }
//
// class _PaymentAuthenticationViewState extends State<PaymentAuthenticationView> {
//   final LocalAuthentication _localAuth = LocalAuthentication();
//
//   bool _isObscure = false;
//
//   String inputMPin = '';
//   String mPin = '';
//
//   bool fiveTextField = false;
//   bool sixTextField = false;
//   bool _isPinVerificationView = false;
//   bool _isfingerPrintVerificationView = false;
//   bool useFingerprintLayout = true;
//   bool isFingerprintLoginEnabled = false;
//
//   final TextEditingController pinController = TextEditingController();
//   final TextEditingController _fieldOne = TextEditingController();
//   final TextEditingController _fieldTwo = TextEditingController();
//   final TextEditingController _fieldThree = TextEditingController();
//   final TextEditingController _fieldFour = TextEditingController();
//   final TextEditingController _fieldFive = TextEditingController();
//   final TextEditingController _fieldSix = TextEditingController();
//
//   void fingerprintEnable() async {
//     bool isPaymentEnable =
//     await SharedPreferenceManager.getFingerPrintPaymentEnableClicked();
//     if (isPaymentEnable) {
//       setState(() {
//         _isPinVerificationView = false;
//         _isfingerPrintVerificationView = true;
//       });
//     } else {
//       setState(() {
//         _isPinVerificationView = true;
//         _isfingerPrintVerificationView = false;
//         useFingerprintLayout = false;
//       });
//     }
//   }
//
//   _mpinRetriever() async {
//     mPin = await SharedPreferenceManager.getMpin();
//   }
//
//   @override
//   void initState() {
//     fingerprintEnable();
//     _mpinRetriever();
//
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (mPin.length == 4) {
//       fiveTextField;
//       sixTextField;
//     } else if (mPin.length == 5) {
//       fiveTextField = true;
//       sixTextField;
//     } else if (mPin.length == 6) {
//       fiveTextField = true;
//       sixTextField = true;
//     }
//
//     return Scaffold(
//       body: SafeArea(
//         child: Container(
//             height: double.infinity,
//             child: Stack(
//               children: [
//                 toolbar(),
//                 Positioned(
//                   top: 60,
//                   left: 10,
//                   right: 10,
//                   child: mPinMainView(),
//                 ),
//               ],
//             )),
//       ),
//     );
//   }
//
//   Widget toolbar() {
//     return Container(
//       height: 120,
//       decoration: BoxDecoration(
//         // color: Palette.primaryColor,
//           color: Theme.of(context).colorScheme.primary,
//           borderRadius: const BorderRadius.only(
//               bottomLeft: Radius.circular(30),
//               bottomRight: Radius.circular(30))),
//       child: Column(
//         children: [
//           SizedBox(
//             height: kToolbarHeight,
//             child: Row(
//               children: [
//                 const SizedBox(width: margin),
//                 backButton(),
//                 const SizedBox(width: 20),
//                 Text(
//                   AppLocalizations.of(context)!.confirmTransaction,
//                   style: toolbarStyle(Palette.white),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget backButton() {
//     return GestureDetector(
//       onTap: () {
//         Navigator.pop(context, true);
//       },
//       child: const Padding(
//         padding: EdgeInsets.all(4),
//         child: Icon(
//           Icons.arrow_back_ios_new,
//           // color: Palette.white,
//           size: nav_back_icon_size,
//         ),
//       ),
//     );
//   }
//
//   Widget mPinMainView() {
//     return Card(
//       shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(cardRadius)),
//       child: Container(
//         margin: const EdgeInsets.all(12),
//         child: SingleChildScrollView(
//           scrollDirection: Axis.vertical,
//           child: Column(
//             children: [
//               Visibility(
//                 visible: _isPinVerificationView,
//                 child: pinVerificationView(),
//               ),
//               Visibility(
//                 visible: _isfingerPrintVerificationView,
//                 child: fingerPrintVerificationView(),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget pinVerificationView() {
//     return Padding(
//       padding: const EdgeInsets.all(1.0),
//       child: Expanded(
//         child: Center(
//           child: Column(
//             children: [
//               const SizedBox(height: 20),
//               Text(
//                 AppLocalizations.of(context)!.enterMpin,
//                 style: mediumHeadingStyle(Palette.textColor),
//               ),
//               const SizedBox(height: 40),
//               mPinInputField(),
//               const SizedBox(height: 10),
//               keyPadView(),
//               const SizedBox(height: 20),
//               fingerPrintLayout(),
//               Center(
//                 child: Text(
//                   AppLocalizations.of(context)!.back,
//                   style: const TextStyle(
//                       color: Palette.textColor,
//                       fontSize: 14,
//                       fontFamily: Strings.fontFamily,
//                       fontWeight: FontWeight.normal),
//                 ),
//               ),
//               const SizedBox(
//                 height: 10,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget fingerPrintVerificationView() {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Column(
//         children: [
//           const SizedBox(
//             height: 20,
//           ),
//           GestureDetector(
//             onTap: () {
//               authenticate();
//             },
//             child: Column(
//               children: [
//                 Center(
//                   child: Container(
//                     width: 100,
//                     height: 100,
//                     decoration: BoxDecoration(
//                         color: Palette.primaryColor, shape: BoxShape.circle),
//                     child: Center(
//                         child: Image.asset(
//                           'assets/icons/ic_fingerprint.png',
//                           width: 50,
//                           height: 50,
//                           color: Palette.white,
//                         )),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 10,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(
//                       left: 12.0, right: 12.0, top: 10, bottom: 10),
//                   child: Center(
//                     child: Text(
//                       AppLocalizations.of(context)!.fingerprintOnTapDescription,
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(
//                           fontFamily: Strings.fontFamily,
//                           color: Palette.textColor,
//                           fontSize: regularTextSize,
//                           fontWeight: FontWeight.w600),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 40,
//                 ),
//               ],
//             ),
//           ),
//           useMpin(),
//           const SizedBox(
//             height: 40,
//           ),
//           Center(
//             child: GestureDetector(
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//                 child: Text(
//                   AppLocalizations.of(context)!.back,
//                   style: regularTextStyle(Palette.textColor, false),
//                 )),
//           ),
//           const SizedBox(
//             height: 30,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget useMpin() {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _isPinVerificationView = true;
//           _isfingerPrintVerificationView = false;
//         });
//       },
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Center(
//               child: Icon(
//                 Icons.dialpad,
//                 color: Palette.primaryColor,
//                 size: 25,
//               )),
//           const SizedBox(
//             width: 10,
//           ),
//           Center(
//             child: Text(
//               AppLocalizations.of(context)!.useMpin,
//               style: TextStyle(
//                   color: Palette.primaryColor,
//                   fontSize: 14,
//                   fontFamily: Strings.fontFamily,
//                   fontWeight: FontWeight.bold),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget fingerPrintLayout() {
//     return Visibility(
//       visible: useFingerprintLayout,
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             _isPinVerificationView = false;
//             _isfingerPrintVerificationView = true;
//           });
//         },
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Center(
//                     child: Icon(
//                       Icons.fingerprint,
//                       color: Palette.primaryColor,
//                       size: 30,
//                     )),
//                 const SizedBox(
//                   width: 10,
//                 ),
//                 Center(
//                   child: Text(
//                     AppLocalizations.of(context)!.useFingerPrint,
//                     style: TextStyle(
//                         color: Palette.primaryColor,
//                         fontSize: 14,
//                         fontFamily: Strings.fontFamily,
//                         fontWeight: FontWeight.bold),
//                   ),
//                 )
//               ],
//             ),
//             const SizedBox(
//               height: 20,
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget mPinInputField() {
//     return Padding(
//       padding: const EdgeInsets.all(1.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Expanded(
//               child: InputView(
//                 _fieldOne,
//                 isObscure: _isObscure,
//               )),
//           // auto focus
//           Expanded(
//               child: InputView(
//                 _fieldTwo,
//                 isObscure: _isObscure,
//               )),
//           // auto focus
//           Expanded(
//               child: InputView(
//                 _fieldThree,
//                 isObscure: _isObscure,
//               )),
//           // auto focus
//           Expanded(
//               child: InputView(
//                 _fieldFour,
//                 isObscure: _isObscure,
//               )),
//           // auto focus
//           Visibility(
//             visible: fiveTextField,
//             child: Expanded(
//                 child: InputView(
//                   _fieldFive,
//                   isObscure: _isObscure,
//                 )),
//           ),
//           // auto focus
//           Visibility(
//             visible: sixTextField,
//             child: Expanded(
//                 child: InputView(
//                   _fieldSix,
//                   isObscure: _isObscure,
//                 )),
//           ),
//           // auto focus
//           const SizedBox(
//             width: 3,
//           ),
//           Expanded(
//             child: GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _isObscure = !_isObscure;
//                   });
//                 },
//                 child:
//                 Icon(_isObscure ? Icons.visibility_off : Icons.visibility)),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget keyPadView() {
//     return Column(
//       children: [
//         keyPadFirstRow(),
//         keyPadSecondRow(),
//         keyPadThirdRow(),
//         keyPadForthRow(),
//       ],
//     );
//   }
//
//   Widget keyPadFirstRow() {
//     return Padding(
//       padding: const EdgeInsets.all(5.0),
//       child: Row(
//         children: [
//           Expanded(
//             child: KeyPadView(
//               num: '1',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//           Expanded(
//             child: KeyPadView(
//               num: '2',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//           Expanded(
//             child: KeyPadView(
//               num: '3',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget keyPadSecondRow() {
//     return Padding(
//       padding: const EdgeInsets.all(5.0),
//       child: Row(
//         children: [
//           Expanded(
//             child: KeyPadView(
//               num: '4',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//           Expanded(
//             child: KeyPadView(
//               num: '5',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//           Expanded(
//             child: KeyPadView(
//               num: '6',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget keyPadThirdRow() {
//     return Padding(
//       padding: const EdgeInsets.all(5.0),
//       child: Row(
//         children: [
//           Expanded(
//             child: KeyPadView(
//               num: '7',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//           Expanded(
//             child: KeyPadView(
//               num: '8',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//           Expanded(
//             child: KeyPadView(
//               num: '9',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget keyPadForthRow() {
//     return Padding(
//       padding: const EdgeInsets.all(5.0),
//       child: Row(
//         children: [
//           Expanded(
//               child: GestureDetector(
//                 onTap: () {
//                   if (_fieldSix.text.isNotEmpty) {
//                     _fieldSix.text = '';
//                   } else if (_fieldFive.text.isNotEmpty) {
//                     _fieldFive.text = '';
//                   } else if (_fieldFour.text.isNotEmpty) {
//                     _fieldFour.text = '';
//                   } else if (_fieldThree.text.isNotEmpty) {
//                     _fieldThree.text = '';
//                   } else if (_fieldTwo.text.isNotEmpty) {
//                     _fieldTwo.text = '';
//                   } else if (_fieldOne.text.isNotEmpty) {
//                     _fieldOne.text = '';
//                   }
//                 },
//                 child: Container(
//                   height: 60,
//                   width: 60,
//                   child: const Center(
//                     child: Icon(
//                       Icons.backspace_outlined,
//                       size: 30,
//                       // color: Palette.black,
//                     ),
//                   ),
//                 ),
//               )),
//           Expanded(
//             child: KeyPadView(
//               num: '0',
//               controllerOne: _fieldOne,
//               controllerTwo: _fieldTwo,
//               controllerThree: _fieldThree,
//               controllerFour: _fieldFour,
//               controllerFive: _fieldFive,
//               controllerSix: _fieldSix,
//             ),
//           ),
//           Expanded(
//             child: GestureDetector(
//               onTap: () {
//                 AppLog.i(tag, "check button clicked");
//                 inputMPin = _fieldOne.text +
//                     _fieldTwo.text +
//                     _fieldThree.text +
//                     _fieldFour.text +
//                     _fieldFive.text +
//                     _fieldSix.text;
//
//                 if (inputMPin == mPin) {
//                   widget.mPin(inputMPin);
//                   Navigator.pop(context);
//                   print('Success');
//                 } else {
//                   Toastutils.showToast(
//                       AppLocalizations.of(context)!.mPinDoesNotMatch);
//                 }
//               },
//               child: const SizedBox(
//                 height: 60,
//                 width: 60,
//                 child: Center(
//                   child: Icon(
//                     Icons.check,
//                     size: 30,
//                     // color: Palette.black,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Future<void> authenticate() async {
//     bool authenticated = false;
//     try {
//       authenticated = await _localAuth.authenticate(
//           localizedReason: 'Authenticate to proceed',
//           options: const AuthenticationOptions(
//               useErrorDialogs: false, biometricOnly: true));
//     } catch (e) {
//       AppLog.e(tag, 'Error: $e');
//     }
//
//     if (authenticated) {
//       if (mPin != null) {
//         widget.mPin(mPin);
//         Navigator.of(context).pop();
//         print(mPin);
//       }
//
//       // Fingerprint authentication successful, perform desired action
//       print('Fingerprint authentication successful');
//     } else {
//       // Fingerprint authentication failed
//       print('Fingerprint authentication failed');
//     }
//   }
// }
//
// class InputView extends StatelessWidget {
//   final TextEditingController controller;
//
//   final bool isObscure;
//
//   const InputView(this.controller, {Key? key, required this.isObscure})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(3.0),
//       child: SizedBox(
//         height: 60,
//         width: 50,
//         child: TextField(
//           textAlign: TextAlign.center,
//           keyboardType: TextInputType.number,
//           controller: controller,
//           maxLength: 1,
//           obscureText: isObscure,
//           readOnly: true,
//           cursorColor: Theme
//               .of(context)
//               .primaryColor,
//           decoration: const InputDecoration(
//               border: OutlineInputBorder(),
//               counterText: '',
//               hintStyle: TextStyle(
//                   fontFamily: Strings.fontFamily,
//                   color: Colors.black,
//                   fontSize: 20.0)),
//           onChanged: (value) {
//             if (value.length == 1) {
//               FocusScope.of(context).nextFocus();
//             }
//           },
//         ),
//       ),
//     );
//   }
// }
//
// class KeyPadView extends StatelessWidget {
//   final String num;
//   final TextEditingController controllerOne;
//   final TextEditingController controllerTwo;
//   final TextEditingController controllerThree;
//   final TextEditingController controllerFour;
//   final TextEditingController controllerFive;
//   final TextEditingController controllerSix;
//
//   const KeyPadView({Key? key,
//     required this.num,
//     required this.controllerOne,
//     required this.controllerTwo,
//     required this.controllerThree,
//     required this.controllerFour,
//     required this.controllerFive,
//     required this.controllerSix})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (controllerOne.text.isEmpty) {
//           controllerOne.text = num;
//         } else if (controllerTwo.text.isEmpty) {
//           controllerTwo.text = num;
//         } else if (controllerThree.text.isEmpty) {
//           controllerThree.text = num;
//         } else if (controllerFour.text.isEmpty) {
//           controllerFour.text = num;
//         } else if (controllerFive.text.isEmpty) {
//           controllerFive.text = num;
//         } else if (controllerSix.text.isEmpty) {
//           controllerSix.text = num;
//         }
//       },
//       child: Padding(
//         padding: const EdgeInsets.all(2.0),
//         child: Container(
//           color: Palette.white,
//           height: 60,
//           width: 60,
//           child: Center(
//             child: Text(
//               num,
//               style: largeHeadingStyle(Palette.black),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

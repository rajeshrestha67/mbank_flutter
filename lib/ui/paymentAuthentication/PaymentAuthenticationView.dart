import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/BiometricUtils.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/Utils.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/BiometricAuthenticator.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PaymentAuthenticationView extends StatefulWidget {
  final Function(String) mPinResult;

  const PaymentAuthenticationView({Key? key, required this.mPinResult}) : super(key: key);

  @override
  _PaymentAuthenticationViewState createState() => _PaymentAuthenticationViewState();
}

class _PaymentAuthenticationViewState extends State<PaymentAuthenticationView> {
  final String TAG = "Authentication";
  List<TextEditingController> controllers = List.generate(6, (index) => TextEditingController());

  int pinLength = 0;
  String mPinFromPrefs = "";
  String mPin = '';
  bool _isObscure = false;

  bool biometricEnabledForPayment = false;
  bool showBiometricVerification = false;
  bool showMPinVerificationPrompt = false;

  final LocalAuthentication _localAuth = LocalAuthentication();
  final biometricAuth = BiometricAuthenticator();
  String biometricTag = 'none';

  mPinRetriever() async {
    mPin = await SharedPreferenceManager.getMpin();
    setState(() {
      mPinFromPrefs = mPin;
    });
  }

  void checkBiometricEnabled() async {
    bool biometricEnabled = await SharedPreferenceManager.getFingerPrintPaymentEnableClicked();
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
    initBiometricTag();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Confirm Transaction"),
            Padding(
              padding: const EdgeInsets.only(top: curvedToolbarBottomMargin, left: padding, right: padding),
              child: Card(
                color: Palette.white,
                child: Padding(
                  padding: const EdgeInsets.all(padding),
                  child: (biometricEnabledForPayment && showBiometricVerification) ? biometricAuthenticateView() : mPinView(),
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
            child: Text("Please enter your transaction pin to proceed", style: regularTextStyle(Palette.black, true))),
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
          if (mPinFromPrefs == getCombinedValue()) {
            widget.mPinResult(getCombinedValue());
            Navigator.of(context).pop();
          } else {
            Toastutils.showToast("mPin doesn't match");
          }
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
                border: Border.all(color: index < pinLength ? Colors.blueAccent : Colors.grey),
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
              // authenticate();
              biometricAuth.authenticate((mPin){
                widget.mPinResult(mPin);
                Navigator.of(context).pop();
              });
            },
            child: Column(
              children: [
                Center(
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(color: Palette.primaryColor, shape: BoxShape.circle),
                    child: Center(
                        child: Image.asset(
                          biometricTag == 'face'
                              ? 'assets/icons/ic_FaceId.png'
                              : 'assets/icons/ic_fingerprint_android.png',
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
                  padding: const EdgeInsets.only(left: 12.0, right: 12.0, top: 10, bottom: 10),
                  child: Center(
                    child: Text(
                      biometricTag == 'face'
                          ? AppLocalizations.of(context)!.faceIdTapDescription
                          : AppLocalizations.of(context)!.fingerprintOnTapDescription,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: Strings.fontFamily, color: Palette.textColor, fontSize: regularTextSize, fontWeight: FontWeight.w600),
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
                style: TextStyle(color: Palette.primaryColor, fontSize: 14, fontFamily: Strings.fontFamily, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget biometricPromptView() {
    return Visibility(
      visible: biometricEnabledForPayment ? !showBiometricVerification : false,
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
                    child: Image.asset(
                      biometricTag == 'face'
                          ? 'assets/icons/ic_FaceId.png'
                          : 'assets/icons/ic_fingerprint_android.png',
                      width: 50,
                      height: 50,
                      color: Palette.primaryColor,
                    )),
                const SizedBox(
                  width: 10,
                ),
                Center(
                  child: Text(
                    biometricTag == 'face'
                        ? AppLocalizations.of(context)!.useFaceId
                        : AppLocalizations.of(context)!.useFingerPrint,
                    style: TextStyle(color: Palette.primaryColor, fontSize: 14, fontFamily: Strings.fontFamily, fontWeight: FontWeight.bold),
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
  void initBiometricTag() async {
    final localAuth = LocalAuthentication();
    final tag = await localAuth.getBiometricTag();
    setState(() {
      biometricTag = tag;
    });
  }
}

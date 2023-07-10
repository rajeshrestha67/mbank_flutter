import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/EncryptionHelper.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:shared_preferences/shared_preferences.dart';


class PaymentAuthenticationView extends StatefulWidget {
  final Function(String) onDataSave;
  const PaymentAuthenticationView({Key? key, required this.onDataSave}) : super(key: key);

  @override
  State<PaymentAuthenticationView> createState() =>
      _PaymentAuthenticationViewState();
}

class _PaymentAuthenticationViewState extends State<PaymentAuthenticationView> {
  final LocalAuthentication _localAuth = LocalAuthentication();


  String mPinCount = '2287';
  String mPin = '';
  bool fiveTextField = false;
  bool sixTextField = false;
  bool _isPinVerificationView=false;
  bool _isfingerPrintVerificationView=false;
  bool useFingerprintLayout=true;
  late SharedPreferences prefs;
  bool isFingerprintLoginEnabled=false;
  String fingerPrintMpin = '';
  final TextEditingController pinController = TextEditingController();
  final TextEditingController _fieldOne = TextEditingController();
  final TextEditingController _fieldTwo = TextEditingController();
  final TextEditingController _fieldThree = TextEditingController();
  final TextEditingController _fieldFour = TextEditingController();
  final TextEditingController _fieldFive = TextEditingController();
  final TextEditingController _fieldSix = TextEditingController();

  void fingerprintEnable() async {
    bool isPaymentEnable =
    await SharedPreferenceManager.getFingerPrintPaymentEnableClicked();
    if (isPaymentEnable) {
      setState(() {
        _isPinVerificationView = false;
        _isfingerPrintVerificationView = true;
      });
    } else {
      setState(() {
        _isPinVerificationView = true;
        _isfingerPrintVerificationView = false;
        useFingerprintLayout = false;
      });
    }
  }



  @override
  void initState() {

    // TODO: implement initState
    if (mPinCount.length == 4) {
      fiveTextField;
      sixTextField;
    } else if (mPinCount.length == 6) {
      fiveTextField = true;
      sixTextField = true;
    }

    super.initState();
    fingerprintEnable();
    _mpinRetriever();
    // isFingerprintLoginEnabled = prefs.getBool('fingerPrintEnableLoginClicked') ?? false;
    // isMpinForEnableBiometric = prefs.getString('pin') ?? '';
    // isMpin = prefs.getString('mPin') ?? '';


  }
  // void loginEnable()async{
  //   isFingerprintLoginEnabled = await SharedPreferenceManager.getFingerPrintLoginEnableClicked()??false;
  //
  // }
  // void ismPin()async{
  //   isMpin = await SharedPreferenceManager.getMpin()??"";
  //   print(isMpin);
  //
  // }
  // void enableBiometricMpin()async{
  //   isMpinForEnableBiometric = await SharedPreferenceManager.getMpinForEnableBiometric()??'';
  //
  // }


  _mpinRetriever() async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
      fingerPrintMpin = prefs.getString('pin') ?? '';

  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  toolbar(),
                  mPinMainView(),
                ],
              ),
            ),
          ),
        ),
    );
  }

  Widget toolbar() {
    return Container(
      height: 100,
      decoration: const BoxDecoration(
          color: Palette.primaryColor,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Flexible(
            flex: 1,
            fit: FlexFit.tight,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context, true);
              },
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Palette.white,
                  size: 16,
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          const Flexible(
            flex: 3,
            fit: FlexFit.tight,
            child: Text(
              Strings.confirmTransaction,
              style: TextStyle(
                  color: Palette.white,
                  fontSize: 16,
                  fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
    );
  }

  Widget mPinMainView() {


    return Container(
      margin: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(8)),
        boxShadow: [
          BoxShadow(
            blurRadius: 1.0,
          ),
        ],
      ),

      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Visibility(
              visible: _isPinVerificationView,
              child: pinVerificationView(),
            ),
            Visibility(
              visible: _isfingerPrintVerificationView,
              child: fingerPrintVerificationView(),
            ),
          ],
        ),
      ),
    );


  }

  Widget pinVerificationView(){
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Expanded(
        child: Center(
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              const Text(
                Strings.enterMpin,
                style: TextStyle(
                    color: Palette.textColor,
                    fontSize: mediumTextSize,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 40,
              ),
              mPinInputField(),

              const SizedBox(
                height: 10,
              ),
              keyPadView(),

              const SizedBox(
                height: 10,
              ),
              fingerPrintLayout(),

              const Center(
                  child: Text(
                    Strings.back,
                    style: TextStyle(
                        color: Palette.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.normal),
                  )),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );

  }

  Widget fingerPrintVerificationView(){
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
                    decoration: const BoxDecoration(
                        color: Palette.primaryColor,
                        shape: BoxShape.circle
                    ),
                    child: Center(child: Image.asset('assets/icons/ic_fingerprint.png',width: 50,height: 50,color: Palette.white,)),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 12.0,right: 12.0,top: 10,bottom: 10),
                  child: Center(
                    child: Text(Strings.fingerprintOnTapDescription,textAlign:TextAlign.center,style: TextStyle(color:Palette.textColor,fontSize: 12,fontWeight: FontWeight.bold),),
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
            child: GestureDetector(onTap:(){Navigator.pop(context);},child: Text(Strings.back,style: TextStyle(color: Palette.textColor,fontSize: 12,fontWeight: FontWeight.normal),)),
          ),
          const SizedBox(
            height: 30,
          ),
        ],
      ),
    );
  }

  Widget useMpin() {
    return GestureDetector(
        onTap: (){
          setState(() {
            _isPinVerificationView = true;
            _isfingerPrintVerificationView = false;
          });
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Center(child: Icon(Icons.dialpad,color: Palette.primaryColor,size: 20,)),
            SizedBox(
              width: 10,
            ),
            Center(child: Text(Strings.useMpin,style: TextStyle(color: Palette.primaryColor,fontSize: 14,fontWeight: FontWeight.bold),),)
          ],
        ),
      );
  }
 Widget fingerPrintLayout() {
    return
      Visibility(
        visible: useFingerprintLayout,
        child: GestureDetector(
          onTap: (){
            setState(() {
              _isPinVerificationView=false;
              _isfingerPrintVerificationView=true;

            });

          },
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Center(child: Icon(Icons.fingerprint,color: Palette.primaryColor,size: 20,)),
                  SizedBox(
                    width: 10,
                  ),
                  Center(child: Text(Strings.useFingerPrint,style: TextStyle(color: Palette.primaryColor,fontSize: 14,fontWeight: FontWeight.bold),),)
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



  Widget mPinInputField() {
    bool _isObscure = false;
    IconData iconData = _isObscure ? Icons.visibility_off : Icons.visibility;
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
              child: OtpInput(
                _fieldOne,

              )),
          // auto focus
          Expanded(
              child: OtpInput(
                _fieldTwo,

              )),
          // auto focus
          Expanded(
              child: OtpInput(
                _fieldThree,

              )),
          // auto focus
          Expanded(
              child: OtpInput(
                _fieldFour,

              )),
          // auto focus
          Visibility(
            visible: fiveTextField,
            child: Expanded(
                child: OtpInput(
                  _fieldFive,

                )),
          ),
          // auto focus
          Visibility(
            visible: sixTextField,
            child: Expanded(
                child: OtpInput(
                  _fieldSix,

                )),
          ),
          // auto focus
          const SizedBox(
            width: 3,
          ),
          Expanded(child: Icon(iconData))
        ],
      ),
    );
  }

  Widget keyPadView() {
    return  Column(
      children: [
        keyPadFirstRow(),
        keyPadSecondRow(),
        keyPadThirdRow(),
        keyPadForthRow(),

      ],
    );
  }
  Widget keyPadFirstRow() {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        children: [
          Expanded(
            child: KeyPadView(
              n: '1',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
          Expanded(
            child: KeyPadView(
              n: '2',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
          Expanded(
            child: KeyPadView(
              n: '3',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
        ],
      ),
    );
  }
  Widget keyPadSecondRow() {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        children: [
          Expanded(
            child: KeyPadView(
              n: '4',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
          Expanded(
            child: KeyPadView(
              n: '5',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
          Expanded(
            child: KeyPadView(
              n: '6',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
        ],
      ),
    );
  }
  Widget keyPadThirdRow() {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Row(
        children: [
          Expanded(
            child: KeyPadView(
              n: '7',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
          Expanded(
            child: KeyPadView(
              n: '8',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
          Expanded(
            child: KeyPadView(
              n: '9',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
        ],
      ),
    );
  }
  Widget keyPadForthRow() {
    return Padding(
      padding: EdgeInsets.all(5.0),
      child: Row(
        children: [
          Expanded(
              child: GestureDetector(
                onTap: () {
                  if (_fieldSix.text.isNotEmpty) {
                    _fieldSix.text = '';
                  } else if (_fieldFive.text.isNotEmpty) {
                    _fieldFive.text = '';
                  } else if (_fieldFour.text.isNotEmpty) {
                    _fieldFour.text = '';
                  } else if (_fieldThree.text.isNotEmpty) {
                    _fieldThree.text = '';
                  } else if (_fieldTwo.text.isNotEmpty) {
                    _fieldTwo.text = '';
                  } else if (_fieldOne.text.isNotEmpty) {
                    _fieldOne.text = '';
                  }
                },
                child: Container(
                  height: 60,
                  width: 60,
                  child: const Center(
                    child: Icon(
                      Icons.backspace_outlined,
                      size: 30,
                      color: Palette.black,),
                  ),
                ),
              )
          ),
          Expanded(
            child: KeyPadView(
              n: '0',
              controllerOne: _fieldOne,
              controllerTwo: _fieldTwo,
              controllerThree: _fieldThree,
              controllerFour: _fieldFour,
              controllerFive: _fieldFive,
              controllerSix: _fieldSix,),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                mPin = _fieldOne.text + _fieldTwo.text +
                    _fieldThree.text + _fieldFour.text +
                    _fieldFive.text + _fieldSix.text;

                if (mPin == mPinCount) {
                  widget.onDataSave(mPin);
                  // Fluttertoast.showToast(
                  //     msg: "mPin match",
                  //     toastLength: Toast.LENGTH_SHORT,
                  //     gravity: ToastGravity.BOTTOM,
                  //     backgroundColor: Palette.primaryColor,
                  //     timeInSecForIosWeb: 1,
                  //     textColor: Colors.white,
                  //     fontSize: 16.0
                  // );
                  Navigator.pop(context);
                  print('Success');
                } else {
                  Fluttertoast.showToast(
                      msg: "mPin does not match",
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Palette.primaryColor,
                      timeInSecForIosWeb: 2,
                      textColor: Colors.white,
                      fontSize: 14.0
                  );
                }
              },
              child: Container(
                height: 60,
                width: 60,
                child: const Center(
                  child: Icon(
                    Icons.check,
                    size: 30,
                    color: Palette.black,),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }

  Future<void> authenticate() async {
    bool authenticated = false;
    try {
      authenticated = await _localAuth.authenticate(
        localizedReason: 'Authenticate to proceed', // Reason for fingerprint authentication
// Show authentication dialog until success or user cancels
      );
    } catch (e) {
      print('Error: $e');
    }

    if (authenticated) {

      if(fingerPrintMpin!=null){
        widget.onDataSave(fingerPrintMpin);
        Navigator.pop(context);

        print(fingerPrintMpin);
      }

      // Fingerprint authentication successful, perform desired action

      
      print('Fingerprint authentication successful');
    } else {
      // Fingerprint authentication failed
      print('Fingerprint authentication failed');
    }
  }







}
class OtpInput extends StatelessWidget {
  final TextEditingController controller;

  const OtpInput(this.controller, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(1.0),
      child: SizedBox(
        height: 60,
        width: 50,
        child: TextField(
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          controller: controller,
          maxLength: 1,
          readOnly: true,
          cursorColor: Theme
              .of(context)
              .primaryColor,
          decoration: const InputDecoration(
              border: OutlineInputBorder(),
              counterText: '',
              hintStyle: TextStyle(color: Colors.black, fontSize: 20.0)),
          onChanged: (value) {
            if (value.length == 1) {
              FocusScope.of(context).nextFocus();
            }
          },
        ),
      ),
    );
  }
}


class KeyPadView extends StatelessWidget {
  final String n;
  final TextEditingController controllerOne;
  final TextEditingController controllerTwo;
  final TextEditingController controllerThree;
  final TextEditingController controllerFour;
  final TextEditingController controllerFive;
  final TextEditingController controllerSix;

  const KeyPadView(
      {Key? key, required this.n, required this.controllerOne, required this.controllerTwo, required this.controllerThree, required this.controllerFour, required this.controllerFive, required this.controllerSix})
      : super(key: key);


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (controllerOne.text.isEmpty) {
          controllerOne.text = n;
        } else if (controllerTwo.text.isEmpty) {
          controllerTwo.text = n;
        } else if (controllerThree.text.isEmpty) {
          controllerThree.text = n;
        } else if (controllerFour.text.isEmpty) {
          controllerFour.text = n;
        } else if (controllerFive.text.isEmpty) {
          controllerFive.text = n;
        } else if (controllerSix.text.isEmpty) {
          controllerSix.text = n;
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Container(
          color: Palette.white,
          height: 60,
          width: 60,
          child: Center(
            child: Text(
              n,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Palette.textColor,
                  fontSize: 25),
            ),
          ),
        ),
      ),
    );
  }




}



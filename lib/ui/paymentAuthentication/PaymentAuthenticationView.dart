import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

class PaymentAuthenticationView extends StatefulWidget {
  const PaymentAuthenticationView({Key? key}) : super(key: key);

  @override
  State<PaymentAuthenticationView> createState() =>
      _PaymentAuthenticationViewState();
}

class _PaymentAuthenticationViewState extends State<PaymentAuthenticationView> {


  String mPinCount = '2287';
  String mPin = '';
  bool fiveTextField = false;
  bool sixTextField = false;

  final TextEditingController pinController = TextEditingController();
  final TextEditingController _fieldOne = TextEditingController();
  final TextEditingController _fieldTwo = TextEditingController();
  final TextEditingController _fieldThree = TextEditingController();
  final TextEditingController _fieldFour = TextEditingController();
  final TextEditingController _fieldFive = TextEditingController();
  final TextEditingController _fieldSix = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (mPinCount.length == 4) {
      fiveTextField;
      sixTextField;
    } else if (mPinCount.length == 6) {
      fiveTextField = true;
      sixTextField = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: double.infinity,
          child: Column(
            children: [
              toolbar(),
              mPinMainView(),
            ],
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
      child: Padding(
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
                  height: 5,
                ),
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
                  print('Success');
                } else {
                  print('mPin does not match');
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
      child: SizedBox(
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
    );
  }




}



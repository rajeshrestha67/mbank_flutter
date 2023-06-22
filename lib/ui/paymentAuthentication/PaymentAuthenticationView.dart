import 'package:flutter/cupertino.dart';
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
   bool _isObscure = false;
   String mPin='2287';
   final TextEditingController _fieldOne = TextEditingController();
   final TextEditingController _fieldTwo = TextEditingController();
   final TextEditingController _fieldThree = TextEditingController();
   final TextEditingController _fieldFour = TextEditingController();
   final TextEditingController _fieldFive = TextEditingController();
   final TextEditingController _fieldSix = TextEditingController();
   final TextEditingController pinController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    IconData iconData=_isObscure?Icons.visibility_off:Icons.visibility;
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: double.infinity,
          child: Column(
            children: [
              Container(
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
              ),
              Container(
                margin: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  boxShadow: [
                    BoxShadow(
                      blurRadius:1.0,
                    ),
                  ],),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children:  [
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
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(child: OtpInput(_fieldOne, true, )), // auto focus
                            Expanded(child: OtpInput(_fieldTwo, true,)), // auto focus
                            Expanded(child: OtpInput(_fieldThree, true,)), // auto focus
                            Expanded(child: OtpInput(_fieldFour, true,)), // auto focus
                            Expanded(child: OtpInput(_fieldFive, true,)), // auto focus
                            Expanded(child: OtpInput(_fieldSix, true,)), // auto focus
                            const SizedBox(
                              width: 3,
                            ),
                            Expanded(child: Icon(iconData))
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Row(
                          children: [
                            Expanded(child: buttonWidget('1'),),
                            Expanded(child: buttonWidget('2'),),
                            Expanded(child: buttonWidget('3'),),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Row(
                          children: [
                            Expanded(child: buttonWidget('4'),),
                            Expanded(child: buttonWidget('5'),),
                            Expanded(child: buttonWidget('6'),),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Row(
                          children: [
                            Expanded(child: buttonWidget('7'),),
                            Expanded(child: buttonWidget('8'),),
                            Expanded(child: buttonWidget('9'),),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Row(
                          children: [
                            Expanded(child:iconButtonWidget(Icons.backspace, () {
                              if (pinController.text.length > 0) {
                                pinController.text = pinController.text
                                    .substring(0, pinController.text.length - 1);
                              }
                              if (pinController.text.length > 5) {
                                pinController.text = pinController.text.substring(0, 3);
                              }
                              onChange(pinController.text);
                            }),
                            ),
                            Expanded(child:buttonWidget('0'), ),

                            // !isPinLogin
                            //     ? iconButtonWidget(Icons.check_circle, () {
                            //   if (pinController.text.length > 5) {
                                // pinController.text = pinController.text.substring(0, 3);
                              // }
                              // onSubmit(pinController.text);
                            // })
                            //     : Container(
                            //   width: buttonSize,
                            // ),
                            Expanded(child:iconButtonWidget(Icons.check, () {
                              if (pinController.text.length > 0) {
                                pinController.text = pinController.text
                                    .substring(0, pinController.text.length - 1);
                              }
                              if (pinController.text.length > 5) {
                                pinController.text = pinController.text.substring(0, 3);
                              }
                              onChange(pinController.text);
                            }),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Center(child: Text(Strings.back,style: TextStyle(color: Palette.textColor,fontSize: 14,fontWeight: FontWeight.normal),)),
                      SizedBox(
                        height: 10,
                      ),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  String MpinHideAndView(){
    if(_isObscure){
      return Strings.star;
    }else{
      return '2234';
    }
  }
   buttonWidget(String buttonText) {
     return SizedBox(
       height: 60,
       width: 60,
       child: ElevatedButton(
         onPressed: () {
           if (pinController.text.length <= 3) {
             pinController.text = pinController.text + buttonText;
             onChange(pinController.text);
           }
         },
         style: ButtonStyle(backgroundColor: MaterialStateProperty.all(Colors.white),),
         child: Center(
           child: Text(
             buttonText,
             style: TextStyle(fontWeight: FontWeight.bold,color: Palette.textColor,fontSize: 25),
           ),
         ),
       ),
     );
   }

   iconButtonWidget(IconData icon, Function function) {
     return InkWell(
       child: Container(
         height: 60,
         width: 60,
         decoration: BoxDecoration(color: Colors.orangeAccent, shape: BoxShape.circle),
         child: Center(
           child: Icon(icon,
             size: 30,
             color: Colors.white,
           ),
         ),
       ),
     );
   }

  void onChange(String text) {

  }


}

class OtpInput extends StatelessWidget {
  final TextEditingController controller;
  final bool autoFocus;
  const OtpInput(this.controller, this.autoFocus, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: 50,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Center(
          child: Expanded(
            child: TextField(
              autofocus: autoFocus,
              textAlign: TextAlign.center,
              controller: controller,
              maxLength: 1,
              cursorColor: Theme.of(context).primaryColor,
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
        ),
      ),
    );
  }

}




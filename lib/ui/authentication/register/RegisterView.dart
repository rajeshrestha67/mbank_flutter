import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/CustomEditTextField.dart';

import '../../../configs/Strings.dart';



class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: RegisterPageState()

    );
  }
}

class RegisterPageState extends StatefulWidget {
  const RegisterPageState({Key? key}) : super(key: key);

  @override
  State<RegisterPageState> createState() => _RegisterPageStateState();

}

class _RegisterPageStateState extends State<RegisterPageState> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            color: Colors.deepPurple,
          ),
          child: Container(
            margin: const EdgeInsets.only(top: 150.0),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(8.0),
                    topRight: Radius.circular(8.0)),
                color: Colors.white

            ),
            child: Container(
              margin: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text("Register",
                    style: TextStyle(color: Colors.deepPurple,fontSize: 16,
                      fontFamily: Strings.fontFamily,
                      fontWeight: FontWeight.normal,
                    ),
                  ),

                  Container(
                    height: 10,
                  ),
                  // CustomEditTextField(labelName: 'Username',keyboardType: TextInputType.text,inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.singleLineFormatter],isPassword: false, hintText: "Enter Your Username",inputValue: TextEditingController().text, errorMsg: 'Field is empty', isValidation: (bool ) {  },),
                  //
                  // Container(
                  //   height: 5,
                  // ),
                  // CustomEditTextField(labelName: 'Password',keyboardType: TextInputType.number,inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],isPassword: true, hintText: "Enter Your Password",inputValue: TextEditingController().text, errorMsg: 'Field is empty', isValidation: (bool ) {  },),

                ],
              ),
            ),
          ),

        )
    );
  }
}



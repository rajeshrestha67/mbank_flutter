import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/ForgotPasswordNewPin.dart';

const String tag = "TestUI";

class TestUI extends StatelessWidget {

  TestUI({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("hello World"),
      )),
    );
  }

}

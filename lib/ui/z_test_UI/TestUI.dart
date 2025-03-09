import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/ForgotPassword/ForgotPasswordNewPin.dart';
import 'package:mbank_app_flutter/ui/change_mPin/change_mPin.dart';
import 'package:mbank_app_flutter/ui/paymentAuthentication/PaymentAuthenticationView.dart';

const String tag = "TestUI";

class TestUI extends StatelessWidget {
  double width = 0;

  TestUI({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => ForgotPasswordNewPin(
                            mobileNumber: "9840173991",
                            otp: "123456",
                          )),
                );
              },
              child: Text(
                "click me",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              )),
        ),
      ),
    );
  }

  void mPinAuthenticated(String mPin) {
    if (mPin.isNotEmpty) {
      Toastutils.showToast("mpin: $mPin");
    }
  }
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/authentication/otpVerificationView/OtpVerificationView.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final mobileNUmberController = TextEditingController();
  final accountNumberController = TextEditingController();
  final selectBranchController = TextEditingController();
  bool emailError = false;
  String emailValue = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [
              AppToolbarView(titleName: 'Forgot Password',),
              inputForm(),
            ],
          ),
        ),
      ),
    );
  }
  Widget inputForm() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Container(
        decoration: BoxDecoration(
            color: Palette.white,
            borderRadius: BorderRadius.circular(15.0),
            boxShadow: const [
              BoxShadow(
                  spreadRadius: 3,
                  blurRadius: 3,
                  color: Colors.black12
              )
            ]
        ),
        child:  Padding(
          padding: const EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "You can use your registered number for requesting OTP to "
                    "reset your MPIN",
                style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8,),
              const Text("Enter Mobile Number *"),
              const SizedBox(height: 8,),
              AppTextField(
                label: '',
                keyboardType: TextInputType.text,
                controller: mobileNUmberController,
                maxLines: 1,
                errorText: "",
                onChanged: (value) {
                  emailValue = value;
                  setState(() {
                    emailError = false;
                  });
                },
              ),
              const SizedBox(height:8),
              const Text("Account Number *"),
              const SizedBox(height: 8,),
              AppTextField(
                label: '',
                keyboardType: TextInputType.text,
                controller: accountNumberController,
                maxLines: 1, errorText: '',
                onChanged: (value) {
                  emailValue = value;
                  setState(() {
                    emailError = false;
                  });
                },
              ),
              const SizedBox(height:8),
              const Text("Select Branch *"),
              const SizedBox(height: 8,),
              AppTextField(
                label: '',
                keyboardType: TextInputType.text,
                controller: accountNumberController,
                maxLines: 1, errorText: '',
                onChanged: (value) {
                  emailValue = value;
                  setState(() {
                    emailError = false;
                  });
                },
              ),
              const SizedBox(height: 8,),
              proceedBtn(),
            ],
          ),
        ),
      ),
    );
  }
  Widget proceedBtn() {
    return AppButton(
        text: "Proceed",
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OtpVerificationView(
                onOtpVerified: (otp) {
                  print(otp);
                },
              ),
            ),
          );
        });
  }
  void proceed(String otp) {
    Toastutils.showToast(otp);
  }
}

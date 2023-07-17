import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';

const String tag = "TestUI";

class TestUI extends StatelessWidget {
  const TestUI({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // home: MyFormView(),
      home: CustomUI(),
    );
  }
}

class CustomUI extends StatefulWidget {
  const CustomUI({Key? key}) : super(key: key);

  @override
  State<CustomUI> createState() => _CustomUIState();
}

class _CustomUIState extends State<CustomUI> {
  TextEditingController emailTextController = TextEditingController();
  TextEditingController mobileTextController = TextEditingController();

  bool emailError = false;
  bool mobileNumberError = false;

  String email = '';
  String mobileNumber = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              AppTextField(
                label: "Email",
                keyboardType: TextInputType.emailAddress,
                controller: emailTextController,
                hasError: emailError,
                errorText: emailError ? "invalid email" : "",
                onChanged: (value) {
                  email = value;
                  setState(() {
                    emailError = false;
                  });
                },
              ),
              const SizedBox(height: 20),
              AppTextField(
                label: "Mobile",
                keyboardType: TextInputType.phone,
                controller: mobileTextController,
                hasError: mobileNumberError,
                errorText: mobileNumberError ? "invalid Mobile number" : "",
                onChanged: (value) {
                  mobileNumber = value;
                  setState(() {
                    mobileNumberError = false;
                  });
                },
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    emailError =
                        !validateEmail(emailTextController.text.toString());
                    mobileNumberError = !validateMobileNumber(
                        mobileTextController.text.toString());
                    if (!emailError && !mobileNumberError) {
                      Toastutils.showToast("All data valid");
                    }
                  });
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool validateEmail(String email) {
    if (email.length == 5) {
      return true;
    } else {
      return false;
    }
  }

  bool validateMobileNumber(String mobileNumber) {
    if (mobileNumber.length == 10) {
      return true;
    } else {
      return false;
    }
  }

/*bool validateMobileNumber() {
    String mobileNumber = mobileTextController.text.toString();
    if (mobileNumber.length == 10 */ /* && mobileNumber.isValidPhone*/ /*) {
      return true;
    } else {
      return false;
    }
  }*/
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/custom/CustomEditTextField/AppTextField.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/CustomButton.dart';

class FeedBackView extends StatefulWidget {
  const FeedBackView({super.key});

  @override
  State<FeedBackView> createState() => _FeedBackViewState();
}

class _FeedBackViewState extends State<FeedBackView> {

  final emailController = TextEditingController();

  FocusNode emailFocusNode = FocusNode();

  bool emailError = false;

  String emailValue = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.green.shade100,
        child: Column(
          children: [
            AppToolbarView(titleName: 'FeedBack Box'),
            feedBackForm(),
          ],
        ),
      ),
    );
  }

  Widget feedBackForm() {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Container(
        height: MediaQuery.of(context).size.height * .58,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
        color: Palette.white,
          borderRadius: BorderRadius.circular(20.0),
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
                "Drop Your FeedBack",
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8,),
              const Text("Email *"),
              const SizedBox(height: 8,),
              AppTextField(
                label: '',
                keyboardType: TextInputType.number,
                controller: emailController,
                hasError: emailError,
                maxLines: 1,
                errorText: emailError ? "Empty email input" : "",
                onChanged: (value) {
                  emailValue = value;
                  setState(() {
                    emailError = false;
                  });
                },
              ),
              const SizedBox(height: 8,),
              const Text("Description *"),
              const SizedBox(height: 8,),
              AppTextField(
                label: '',
                keyboardType: TextInputType.number,
                controller: emailController,
                hasError: emailError,
                maxLines: 10,
                errorText: emailError ? "Empty email input" : "",
                onChanged: (value) {
                  emailValue = value;
                  setState(() {
                    emailError = false;
                  });
                },
              ),
              const SizedBox(height: 8,),
              const CustomButton(titleName: "proceed")
            ],
          ),
        ),
      ),
    );
  }
}

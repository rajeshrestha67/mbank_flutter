import 'package:flutter/material.dart';

import '../../configs/Dimens.dart';
import '../../configs/Palette.dart';
import '../custom/CustomEditTextField/AppTextField.dart';
import '../custom/appToolbar/AppToolbar.dart';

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
        height: MediaQuery.of(context).size.height * .6,
        width: MediaQuery.of(context).size.width,
        color: Palette.white,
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
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

import '../../../../configs/Strings.dart';

class LoginHeaderView extends StatefulWidget {
  const LoginHeaderView({Key? key}) : super(key: key);

  @override
  State<LoginHeaderView> createState() => _LoginHeaderView();
}

class _LoginHeaderView extends State<LoginHeaderView> {
  final mobileNumberController = TextEditingController();
  final passwordController = TextEditingController();

  FocusNode mobileNumberFocusNode = FocusNode();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Image(
            height: 120,
            width: MediaQuery.of(context).size.width,
            image: const AssetImage('assets/images/img_bank_banner.png'),
          ),
          const Text(
            Strings.enterYourCredentialsBelowToLogin,
            style: TextStyle(fontSize: 12, color: Palette.white),
          ),
          Card(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12))),
            margin: const EdgeInsets.all(Dimens.margin),
            child: Padding(
              padding: const EdgeInsets.all(Dimens.doublePadding),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      //login textfield
                      Text(
                        Strings.login,
                        style: TextStyle(
                            color: Palette.textColor,
                            fontSize: Dimens.largeTextSize,
                            fontFamily: 'Louis',
                            fontWeight: FontWeight.w700),
                      ),
                      //register textfield
                      Text(Strings.register),
                    ],
                  ),
                  Form(
                    key: formKey,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20.0, horizontal: 0.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          //mobile number field
                          TextFormField(
                            controller: mobileNumberController,
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: Palette.editTextBgColor,
                                prefixIcon: const Icon(Icons.person_2_outlined),
                                hintText: Strings.mobileNumber,
                                hintStyle: const TextStyle(
                                    color: Palette.hintTextColor,
                                    fontFamily: Strings.fontFamily),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Palette.editTextStrokeColor,
                                      width: 0.6),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Palette.editTextStrokeColor,
                                      width: 0.6),
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                contentPadding: const EdgeInsets.all(0.0)),
                          ),
                          const SizedBox(height: 20),

                          //password field
                          TextFormField(
                            controller: passwordController,
                            decoration: InputDecoration(
                                filled: true,
                                fillColor: Palette.editTextBgColor,
                                prefixIcon: const Icon(
                                  Icons.key,
                                  color: Palette.hintTextColor,
                                ),
                                hintText: Strings.password,
                                hintStyle: const TextStyle(
                                    color: Palette.hintTextColor,
                                    fontFamily: Strings.fontFamily),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: const BorderSide(
                                      color: Palette.editTextStrokeColor,
                                      width: 0.6),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Palette.editTextStrokeColor,
                                      width: 0.6),
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                                contentPadding: const EdgeInsets.all(0.0)),
                          )
                        ],
                      ),
                    ),
                  ),

                  const Text(
                    Strings.signInConsent,
                    style: TextStyle(
                        fontSize: Dimens.smallTextSize,
                        color: Palette.secondaryTextColor),
                  ),

                  const SizedBox(height: 20),

                  //Login button
                  TextButton(
                    child: const Text(Strings.login),
                    style: TextButton.styleFrom(
                        backgroundColor: Palette.primaryColor,
                        primary: Palette.white,
                        minimumSize: const Size.fromHeight(50),
                        shape: const RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(15)))),
                    onPressed: () {},
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      //forgot password
                      Text(
                        Strings.forgotPassword,
                        style: TextStyle(
                            fontSize: Dimens.smallTextSize,
                            color: Palette.secondaryTextColor),
                      ),
                      Text(
                        Strings.loginHelp,
                        style: TextStyle(
                            fontSize: Dimens.smallTextSize,
                            color: Palette.secondaryTextColor),
                      ),
                      Text(
                        Strings.faq,
                        style: TextStyle(
                            fontSize: Dimens.smallTextSize,
                            color: Palette.secondaryTextColor),
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

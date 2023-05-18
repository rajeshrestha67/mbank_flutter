import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/authentication/signUpView/SignUpView.dart';
import 'package:mbank_app_flutter/ui/onBoarding/OnBoardingView.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Container(
          color: Palette.white,
          child: Column(children: const <Widget>[
            Expanded(
              child: Image(
                height: 250,
                width: 250,
                image: AssetImage('assets/images/img_mbank_logo.png'),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(50.0),
              child: Text(
                "mBank Smart banking",
                style: TextStyle(
                  color: Palette.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: Dimens.regularTextSize,
                ),
              ),
            )
          ]),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
      () => {
        navigate(),
      },
    );
  }

/*navigate() async {
    bool isWalkThroughShown =
        await SharedPreferenceManager.getWalkthroughShown();
    Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (BuildContext context) =>
            isWalkThroughShown ? const SignUpView() : const OnBoardingView()));
    if (isWalkThroughShown) {
    } else {}
  }*/

  navigate() async {
    bool isWalkThroughShown =
        await SharedPreferenceManager.getWalkthroughShown();
    Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (BuildContext context) =>
            isWalkThroughShown ? const SignUpView() : const OnBoardingView()));
    if (isWalkThroughShown) {
    } else {}
  }
}

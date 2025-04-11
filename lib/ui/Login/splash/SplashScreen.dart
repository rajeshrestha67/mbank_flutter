import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/LoginScreen.dart';
import 'package:mbank_app_flutter/ui/Login/onBoarding/OnBoardingView.dart';
import 'package:mbank_app_flutter/ui/Login/choosePreferences/choosePreferences.dart';

import '../../../configs/Dimens.dart';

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
          child: Column(children: <Widget>[
            const Expanded(
              child: Image(
                height: 250,
                width: 250,
                image: AssetImage('assets/images/img_mbank_logo.png'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(50.0),
              child: Text(
                "mBank Smart banking",
                style: TextStyle(
                  color: Palette.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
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
      const Duration(seconds: 2),
      () {
        navigate();
      },
    );
  }

  navigate() async {
    bool isWalkThroughShown =
        await SharedPreferenceManager.getWalkthroughShown();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (BuildContext context) => isWalkThroughShown
            ? const LoginScreen()
            : const OnBoardingView(),
      ),
    );
    bool isPreferenceShown =
    await SharedPreferenceManager.getPreferencesShown();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (BuildContext context) => isPreferenceShown
            ? const LoginScreen()
            : const ChoosePreferences(),
      ),
    );
    /*Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OnBoardingView(),
      ),
    );*/
    if (isWalkThroughShown) {
    } else {}
  }
}

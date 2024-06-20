import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/LoginScreen.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/login_view_redesign.dart';
import 'package:mbank_app_flutter/ui/onBoarding/OnBoardingView.dart';

import '../../../configs/Dimens.dart';
import '../../configs/Strings.dart';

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
    // Navigator.of(context).pushReplacement(
    //   MaterialPageRoute(
    //     builder: (BuildContext context) => isWalkThroughShown
    //         ? const LoginScreenRedesign()
    //         : const OnBoardingView(),
    //   ),
    // );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OnBoardingView(),
      ),
    );
    if (isWalkThroughShown) {
    } else {}
  }
}

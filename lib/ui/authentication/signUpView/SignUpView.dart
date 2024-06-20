import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../configs/Dimens.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({Key? key}) : super(key: key);

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(
      body: SafeArea(
          child: Stack(children: [
            const Image(
              image: AssetImage('assets/images/signup_screen_backgroud.png'),
            ),
            Opacity(
              opacity: 0.5,
              child: Container(
                color: Palette.primaryColor,
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.symmetric(vertical: 30),
                    height: 80,
                    width: 80,
                    decoration: const BoxDecoration(
                      color: Palette.white,
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                    ),
                    child: Image(
                        height: 80,
                        width: 100,
                        image: AssetImage(
                            '${AssetsManager
                                .getAssetFilePath()}ic_launcher.png'),
                    )),
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                  padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                  margin: const EdgeInsets.symmetric(vertical: 30),
                  decoration: const BoxDecoration(
                    color: Palette.white,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(0),
                        bottomLeft: Radius.circular(50),
                        bottomRight: Radius.circular(00),
                        topLeft: Radius.circular(50)),
                  ),
                  child: const Image(
                    height: 80,
                    width: 100,
                    image: AssetImage('assets/images/img_mbank_logo.png'),
                  )),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                height: height * 0.4,
                child: Stack(
                  children: [
                    const Image(
                      image: AssetImage('assets/images/img_concave_1.png'),
                      fit: BoxFit.fill,
                      width: double.infinity,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Text(
                             AppLocalizations.of(context)!.organizationName,
                            style: TextStyle(
                                fontSize: largeTextSize,
                                fontWeight: FontWeight.bold,
                                color: Palette.primaryColor),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          const Text(
                            'mBank Smart App is s cloud based mobile banking setup designed to enable mobility for co-operatives, microfinances, financial institutions and banks',
                            style: TextStyle(fontSize: regularTextSize),
                          ),
                          const SizedBox(
                            height: 32,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                      foregroundColor: Palette.primaryColor,
                                      side:  BorderSide(
                                          color: Palette.primaryColor,
                                          width: 1.0,
                                          style: BorderStyle.solid),
                                      shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(10)))),
                                  onPressed: () {
                                    Toastutils.showToast(
                                        'Register button clicked');
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Text(AppLocalizations.of(context)!.register),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Hero(
                                  tag: 'button',
                                  child: TextButton(
                                    style: TextButton.styleFrom(
                                        foregroundColor: Palette.white,
                                        backgroundColor: Palette.primaryColor,
                                        padding: const EdgeInsets.all(12.0),
                                        shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10)))),
                                    onPressed: () {
                                      Navigator.pushNamed(context, RouteConstants.loginViewRedesign);
                                    },
                                    child: Text(AppLocalizations.of(context)!.login),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ])),
    );
  }
}

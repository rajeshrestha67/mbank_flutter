import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/CustomToolBar/CustomToolbar.dart';

class TopUpView extends StatefulWidget {
  const TopUpView({Key? key}) : super(key: key);

  @override
  State<TopUpView> createState() => _TopUpViewState();
}

bool _isObscure = false;
String balance = Strings.npr + ' 99900';

class _TopUpViewState extends State<TopUpView> {
  void toggleObscure() {
    setState(() {
      _isObscure = !_isObscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.primaryColor.withOpacity(0.1),
          child: Column(
            children: [
              const CustomToolbarView(titleName: Strings.topUp),
              mobileTopUpMainView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mobileTopUpMainView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          firstCardView(),
        ],
      ),
    );
  }

  Widget firstCardView() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 400,
        margin: const EdgeInsets.only(left: 5.0, right: 5.0, bottom: 10.0),
        width: double.infinity,
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            color: Palette.white),
        child: Column(
          children: [selectAccount()],
        ),
      ),
    );
  }

  Widget selectAccount() {
    IconData iconData = _isObscure ? Icons.visibility_off : Icons.visibility;
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 90,
        margin: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(15)),
            border: Border.all(width: 0.2, color: Palette.black)),
        child: Column(
          children: [
            Flexible(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 10.0, right: 10.0, top: 15.0, bottom: 10.0),
                child: Row(
                  children: [
                    Expanded(
                        child: Row(
                          children: [
                            Text(
                              getText(),
                              style: const TextStyle(
                                  color: Palette.black,
                                  fontSize: Dimens.mediumTextSize,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            GestureDetector(
                              onTap: toggleObscure,
                              child: Icon(
                                iconData,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                    ),

                    SizedBox(
                      child: Container(
                        height: 30,
                        color: Palette.primaryColor,
                        child: const Center(
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: 15.0, right: 15.0, top: 5.0, bottom: 5.0),
                            child: Text(
                              Strings.primary,
                              style: TextStyle(
                                  color: Palette.white,
                                  fontSize: Dimens.regularTextSize,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  String getText() {
    if (_isObscure) {
      return Strings.balanceInvisible;
    }
    // Return your original text here
    return balance;
  }
}

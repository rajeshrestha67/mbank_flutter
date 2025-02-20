import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

class ImmediateServiceScreen extends StatelessWidget {
  const ImmediateServiceScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Service under construction",
          style: mediumTextStyle(Palette.accentColor, false),
        ),
      ),
    );
  }
}

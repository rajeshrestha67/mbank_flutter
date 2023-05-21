import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/main_common.dart';

import 'FlavorConfig.dart';

void main() {
  /* final aaratiConfig = FlavorConfig()
      ..appTitle ="Aarati Smart Banking"
      ..theme = ThemeData.light().appBarTheme.copyWith(
        backgroundColor: Color(0xff654321),
      )*/

  final pokharaRoyalConfig = FlavorConfig(
    appTitle: "Pokhara Royal Flutter",
    clientId: "c3",
    clientSecret: "s3",
    theme: ThemeData.light().copyWith(
        primaryColor: const Color(0xff00A499),
        appBarTheme: ThemeData.light()
            .appBarTheme
            .copyWith(backgroundColor: const Color(0xFF006747))),
  );

  mainCommon(pokharaRoyalConfig);
}

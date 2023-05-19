import 'package:flutter/material.dart';

import 'FlavorConfig.dart';
import 'main_common.dart';

void main(){
  final pokharaRoyalConfig = FlavorConfig(
    appTitle: "Pokhara Royal Smart banking",
    theme: ThemeData.light().copyWith(
        primaryColor: const Color(0xff00A499),
        appBarTheme: ThemeData.light()
            .appBarTheme
            .copyWith(backgroundColor: const Color(0xFF006747))),
  );

  mainCommon(pokharaRoyalConfig);
}
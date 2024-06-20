import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    background: const Color(0xffEFF2F5),
    primary: Palette.primaryColor,
    secondary: Palette.liteGrey,
    onBackground: Palette.white,
    onPrimaryContainer: Colors.white,
    surface: Colors.grey.shade200,
    secondaryContainer: Palette.iconBackground,
  ),
  iconTheme: IconThemeData(
    color: Palette.primaryColor,
    // color: Colors.purple,

  ),
  textTheme: TextTheme(
    bodyText1: const TextStyle(color: Colors.black),
    headline2: const TextStyle(color: Palette.textColor),
    // bodyText2: TextStyle(color: Palette.primaryColor),
  ),
  shadowColor: Colors.black54,
  bottomAppBarTheme: const BottomAppBarTheme(
    color: Colors.white54,
  )

);

ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(
    background: Color(0xff1f1f1f),
    primary: Color(0xff2D3247),
    secondary: Color(0xff382039),
    onBackground: Color(0xff261C2C),
    onPrimaryContainer: Color(0xff454545),
    surface: Colors.black45,
    secondaryContainer: Colors.black54,
  ),
  iconTheme: const IconThemeData(
    // color:  Color(0xffECDBBA),
    color:  Color(0xff40F1D1),
  ),
  textTheme: const TextTheme(
    bodyText1: TextStyle(color: Color(0xffE2DFD0)),
    headline2: TextStyle(color: Colors.white70),
    // bodyText2: TextStyle(color: Colors.white70),
  ),
  shadowColor: Colors.white54,
  bottomAppBarTheme: BottomAppBarTheme(
    color: const Color(0xff02092C).withAlpha(255),
  )
);

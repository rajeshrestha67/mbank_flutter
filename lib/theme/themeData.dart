import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    primary: Palette.primaryColor,
    secondary: Palette.liteGrey,
    onPrimaryContainer: Colors.white,
    surface: Colors.grey.shade200,
    onSecondaryContainer: Palette.iconBackground,
  ),
  iconTheme: IconThemeData(
    color: Palette.primaryColor,
    // color: Colors.purple,

  ),
  textTheme: const TextTheme(
    bodySmall: TextStyle(color: Colors.black),
    bodyLarge: TextStyle(color: Palette.textColor),
  ),
  shadowColor: Colors.black12,
  bottomAppBarTheme: const BottomAppBarTheme(
    color: Colors.white54,
  )

);

ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF1e1f22),
    secondary: Color(0xFF1e1f22),
    onPrimaryContainer: Color(0xff454545),
    surface: Color(0xFF1e1f22),
    onSecondaryContainer: Colors.black54,
  ),
  iconTheme: const IconThemeData(
    // color:  Color(0xffECDBBA),
    color:  Color(0xff40F1D1),
  ),
  textTheme: const TextTheme(
    bodySmall: TextStyle(color: Color(0xffE2DFD0)),
    bodyLarge: TextStyle(color: Colors.white70),
  ),
  shadowColor: Colors.white54,
  bottomAppBarTheme: BottomAppBarTheme(
    color: const Color(0xff02092C).withAlpha(255),
  )
);

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: Palette.primaryColor,
      onPrimaryContainer: Palette.white, // eg: background for parent container
      surface: Palette.offWhite, //eg : for card or child container
      secondary: Palette.ltGrey,

      onSecondaryContainer: Palette.iconBackground,
    ),
    iconTheme: IconThemeData(
      color: Palette.primaryColor,
    ),
    textTheme: const TextTheme(
      bodySmall: TextStyle(color: Palette.secondaryTextColor),
      bodyMedium: TextStyle(color: Palette.textColor),
      bodyLarge: TextStyle(color: Palette.textColorBlack),
    ),
    shadowColor: Colors.black12,
    bottomAppBarTheme: const BottomAppBarTheme(
      color: Colors.white54,
    ));

ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: Palette.primaryColorDark,
      //primary dark color
      onPrimaryContainer: Palette.primaryColorDarkDim,
      //eg: background for parent container
      surface: const Color(0xFF1e1f22),
      //for card background color
      secondary: const Color(0xFF1e1f22),

      primaryContainer: Palette.primaryColorDim,
      onSecondaryContainer: Colors.black54,
    ),
    iconTheme:  IconThemeData(
      // color:  Color(0xffECDBBA),
      color: Palette.iconColorDark,
    ),
    textTheme: TextTheme(
      bodySmall: TextStyle(color: Palette.textColorWhite),
      bodyMedium: TextStyle(color: Palette.textColorWhite),
      bodyLarge: TextStyle(color: Palette.textColorWhite),
    ),
    shadowColor: Colors.white54,
    bottomAppBarTheme: BottomAppBarTheme(
      color: const Color(0xff02092C).withAlpha(255),
    ));



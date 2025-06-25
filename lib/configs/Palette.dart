import 'package:flutter/material.dart';

class Palette {
  // static const Color primaryColor = Color(0xFF00863E);
  static Color primaryColor = Color(0xFF07b66c);
  static Color primaryColorDim = Color(0xFF07b689);
  static Color secondaryColor = Color(0xFF07b66c);
  static Color accentColor = Color(0xffdd7643);

  // static const Color backgroundColor = Color(0xFFefefed);
  // static const Color backgroundColor = Color(0xFFfafafa);
  static const Color backgroundColor = Color(0xFFedf1f6);
  static const Color surfaceColor = Color(0xFFffffff);
  static const Color onSurfaceColor = Color(0xFF333333);

  static const Color backgroundColorDark = Color(0xFF212529);
  static const Color surfaceColorDark = Color(0xFF2a2e32);
  static const Color onSurfaceColorDark = Color(0xFF057415);


  static const Color ltGrey = Color(0xFFd3d3d3);
  static const Color liteGrey = Color(0xFFf3f3f3);

  static const Color primaryColorDark = Color(0xFFff0000);
  static const Color primaryColorDarkDim = Color(0xff454545);

  static const Color white = Color(0xFFFFFFFF);
  static const Color whiteTextColor = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFFAF9F6);

  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFFaeaeae);
  static const Color boxShadowColor = Color(0xFFaeaeae);

  static const Color textColor = Color(0xFF333333);
  static const Color textColorBlack = Color(0xFF000000);
  static const Color textColorWhite = Color(0xFFFFFFFF);
  static const Color secondaryTextColor = Color(0xFF9d9d9d);
  static const Color hintTextColor = Color(0xFF9d9d9d);

  // static const Color iconColor = Color(0xFF888888);
  static const Color iconColor = Color(0xFF484848);
  static const Color iconColorDark = Color(0xFFFAF9F6); //for dark theme

  static const Color toastColor = Color(0xffdd7643);

  static const Color toastTextColor = Color(0xffFFFFFF);

  // static const Color editTextBgColor = Color(0xFFedeff1);
  static const Color editTextBgColor = Color(0xFFFFFFFF);
  static const Color editTextStrokeColor = Color(0xFF9d9d9d);
  static const Color editTextErrorColor = Color(0xFFff0000);
  static const Color textFieldEditColor = Color(0xFFFFCE30);

  static const Color success = Color(0xFF008000);
  static const Color failed = Color(0xFFFF0000);
  static const Color red = Color(0xFFFF0000);
  static Color loginBgColor = primaryColor;
  static const Color errorColor = Color(0xFFFE6E75);
  static const Color infoColor = Color(0xFF49BFE9);
  static const Color verifiedColor = Color(0xFF07b66c);
  static const Color green = Color(0xFF008000);
  static const Color lt_green = Color(0xFF04ca4c);
  static const Color orange = Color(0xFFFFA500);
  static const Color disclaimerColor = Color(0xFF008000);

  static const Color borderColor = Color(0xFF8A8A8A);
  static const Color dividerColor = Color(0x1F000000);

  static const Color iconBackground = Color(0xFFF9F7FD);

  static Color getPrimaryColorWithOpacity() {
    return Palette.primaryColor.withOpacity(0.2);
  }

  static Color getBackgroundColorWithOpacity() {
    // return Palette.primaryColor.withOpacity(0.2);
    return Palette.backgroundColor;
  }

  static Color backgroundColorForEvents() {
    return Palette.primaryColor.withOpacity(0.2);
    // return Palette.toastColor;
  }
// static Color getBackgroundColorWithOpacityPurple() {
//   return Colors.purple.withOpacity(0.2);
// }
}

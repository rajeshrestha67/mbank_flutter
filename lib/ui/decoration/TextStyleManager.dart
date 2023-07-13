import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

import '../../configs/Palette.dart';

FontWeight regularText = FontWeight.w600;
FontWeight boldText = FontWeight.w900;

TextStyle regularTextStyleColorWhite() {
  return const TextStyle(
      color: Palette.white,
      fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w600);
}

TextStyle regularTextStyleColorblack() {
  return const TextStyle(
      color: Palette.textColor,
      fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w600);
}

TextStyle getMediumHeadingStyle() {
  return const TextStyle(
      color: Palette.white,
      fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: mediumHeadingSize);
}

TextStyle getMediumHeadingStyleBlack() {
  return const TextStyle(
      color: Palette.black,
      fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: mediumHeadingSize);
}

TextStyle getLargeHeadingStyleBlack() {
  return const TextStyle(
      color: Palette.black,
      fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w900,
      fontSize: largeTextSize);
}

/*TextStyle getMediumFontStyle(Color textColor) {
  Color txtColor = Palette.white;
  return const TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w800);
}*/

TextStyle toolbarStyleWhite() {
  return const TextStyle(
      color: Palette.white,
      fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w600,
      fontSize: toolbarTextSize);
}

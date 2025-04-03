import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

import '../../../configs/Dimens.dart';

const FontWeight regularText = FontWeight.w400;
const FontWeight mediumFontWeight = FontWeight.w500;
const FontWeight boldText = FontWeight.w800;

/*
TextStyle regularTextStyle() {
  return const TextStyle(
      color: Palette.textColor,
      fontFamily: Strings.fontFamily,
      fontWeight: regularText);
}*/

TextStyle regularTextStyle(Color textColor, bool isBold) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontSize: regularTextSize,
      fontWeight: (isBold) ? mediumFontWeight : regularText);
}

TextStyle regularTextStyleWithOutColor(bool isBold) {
  return TextStyle(
      fontFamily: Strings.fontFamily,
      fontSize: regularTextSize,
      fontWeight: (isBold) ? mediumFontWeight : regularText);
}

TextStyle regularTextStyleWithOutColorAndLargerText(bool isBold) {
  return TextStyle(
      fontFamily: Strings.fontFamily,
      fontSize: mediumTextSize,
      fontWeight: (isBold) ? boldText : regularText);
}

TextStyle smallTextStyle(Color textColor) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontSize: smallTextSize,
      fontWeight: regularText);
}
TextStyle extraSmallTextStyle(Color textColor) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontSize: extraSmallTextSize,
      fontWeight: regularText);
}

TextStyle semiMediumTextStyle(Color textColor, bool isBold) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontSize: semiMediumTextSize,
      fontWeight: (isBold) ? boldText : mediumFontWeight);
}

TextStyle mediumTextStyle(Color textColor, bool isBold) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontSize: mediumTextSize,
      fontWeight: (isBold) ? boldText : mediumFontWeight);
}

TextStyle ltMediumTextStyle(Color textColor) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontSize: ltMediumTextSize,
      fontWeight: mediumFontWeight);
}

TextStyle mediumHeadingStyle(Color textColor) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontWeight: mediumFontWeight,
      fontSize: mediumHeadingSize);
}

TextStyle largeTextStyle(Color textColor, bool isBold) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontSize: largeTextSize,
      fontWeight: (isBold) ? boldText : mediumFontWeight);
}

TextStyle largeHeadingStyle(Color textColor) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w900,
      fontSize: largeTextSize);
}

TextStyle toolbarStyle(Color textColor) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontWeight: regularText,
      fontSize: toolbarTextSize);
}

TextStyle loginTextStyle(Color textColor) {
  return TextStyle(
      color: textColor,
      fontFamily: 'louis',
      fontWeight: mediumFontWeight,
      fontSize: largeTextSize);
}

TextStyle mediumTextStyleForHeading(Color textColor) {
  return TextStyle(
      color: textColor,
      fontFamily: Strings.fontFamily,
      fontWeight: mediumFontWeight,
      fontSize: regularTextSize);
}

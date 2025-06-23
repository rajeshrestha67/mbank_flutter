import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';

import '../../configs/Dimens.dart';
import '../../configs/Palette.dart';
import '../../configs/Strings.dart';

BoxDecoration getRoundEdgesBottom(BuildContext context) {
  double bottomCornerRadius = 50;
  return BoxDecoration(
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(bottomCornerRadius),
      bottomRight: Radius.circular(bottomCornerRadius),
    ),
    // color: Palette.primaryColor,
    color: Theme.of(context).colorScheme.primary,
  );
}

BoxDecoration border(Color color) {
  return BoxDecoration(
      borderRadius: const BorderRadius.all(
        Radius.circular(textFieldRadius),
      ),
      border: Border.all(color: color, width: borderWidth));
}

BoxDecoration strokeBorder(Color color, double radius) {
  return BoxDecoration(
      borderRadius: BorderRadius.all(
        Radius.circular(radius),
      ),
      border: Border.all(color: color, width: borderWidth));
}

BoxDecoration borderWithColor(Color color) {
  return BoxDecoration(
    borderRadius: const BorderRadius.all(
      Radius.circular(textFieldRadius),
    ),
    color: color,
  );
}

BoxDecoration roundEdges(Color color) {
  double bottomCornerRadius = cardRadius;
  return BoxDecoration(
    borderRadius: BorderRadius.all(
      Radius.circular(bottomCornerRadius),
    ),
    color: color,
  );
}

// BoxDecoration bankBannerDecoration(Color color) {
BoxDecoration bankBannerDecoration() {
  double bottomCornerRadius = 30;
  return BoxDecoration(
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(bottomCornerRadius),
      bottomRight: Radius.circular(bottomCornerRadius),
    ),
    // color: color,
  );
}

BoxDecoration getRoundEdgesTopLeftRightOnly() {
  double bottomCornerRadius = 20;
  return BoxDecoration(
    borderRadius: BorderRadius.only(
      topRight: Radius.circular(bottomCornerRadius),
      topLeft: Radius.circular(bottomCornerRadius),
    ),
    color: Palette.white,
  );
}

BoxDecoration getCircularEdgeWhiteBg(BuildContext context) {
  double bottomCornerRadius = 12;
  return BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(bottomCornerRadius)),
    // color: Palette.white,
    color: Theme.of(context).colorScheme.onBackground,
  );
}

BoxDecoration getBackgroundWithPrimaryColor(BuildContext context) {
  return BoxDecoration(
    // color: Palette.primaryColor,
    color: Theme.of(context).colorScheme.primary,
  );
}

InputDecoration inputDecoration(String label, bool hasError, String errorText) {
  return InputDecoration(
    filled: true,
    fillColor: Palette.editTextBgColor,
    //hintText: label ?? '',
    labelText: label ?? '',
    hintStyle: const TextStyle(
        color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
          color: hasError
              ? Palette.editTextErrorColor
              : Palette.editTextStrokeColor,
          width: borderWidth),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.0),
      borderSide: BorderSide(
          color: hasError
              ? Palette.editTextErrorColor
              : Palette.editTextStrokeColor,
          width: borderWidth),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.0),
      borderSide: BorderSide(
          color: hasError
              ? Palette.editTextErrorColor
              : Palette.editTextStrokeColor,
          width: borderWidth),
    ),
    /*errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide(
            color: hasError
                ? Palette.editTextErrorColor
                : Palette.editTextStrokeColor,
            width: 0.6),
      ),*/
    contentPadding: const EdgeInsets.only(left: 10, right: 10),
    errorText: hasError ? errorText : null,
  );
}

btnStyleWithPrimaryColor() {
  return TextButton.styleFrom(
      foregroundColor: Palette.white,
      backgroundColor: Palette.primaryColor,
      minimumSize: const Size.fromHeight(40),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15))));
}

btnStyleWithNegativeColor() {
  return TextButton.styleFrom(
      foregroundColor: Palette.white,
      backgroundColor: Palette.red,
      minimumSize: const Size.fromHeight(40),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15))));
}

BoxDecoration shadowEffect() {
  return const BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(cardRadius)),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 10,
        blurStyle: BlurStyle.normal,
        spreadRadius: 5,
      ),
    ],
  );
}

///another shadow effect
/*decoration: BoxDecoration(
color: context.onPrimaryColor,
boxShadow: [
BoxShadow(
color: context.shadowColor,
spreadRadius: 0,
blurRadius: 10,
),
],
borderRadius: BorderRadius.circular(12.0),
)*/

BoxDecoration linearGradient(BuildContext context) {
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  var lightGradient = [
    context.primaryColor,
    Colors.white,
  ];

  var darkGradient = [
     context.primaryColor,
    context.primaryContainerColor,
  ];

  return BoxDecoration(
    gradient: LinearGradient(
      colors: isDarkMode ? darkGradient : lightGradient,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );
}

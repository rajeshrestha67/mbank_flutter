import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';

BoxDecoration getRoundEdgesBottom() {
  double bottomCornerRadius = 50;
  return BoxDecoration(
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(bottomCornerRadius),
      bottomRight: Radius.circular(bottomCornerRadius),
    ),
    color: Palette.primaryColor,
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

BoxDecoration getCircularEdgeWhiteBg() {
  double bottomCornerRadius = 12;
  return BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(bottomCornerRadius)),
    color: Palette.white,
  );
}

BoxDecoration getbackgroundWithPrimaryColor() {
  return const BoxDecoration(
    color: Palette.primaryColor,
  );
}

InputDecoration inputDecoration(String? hint) {
  return InputDecoration(
      filled: true,
      fillColor: Palette.editTextBgColor,
      hintText: hint ?? '',
      hintStyle: const TextStyle(
          color: Palette.hintTextColor, fontFamily: Strings.fontFamily),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide:
            const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide:
            const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
        borderRadius: BorderRadius.circular(30.0),
      ),
      contentPadding: const EdgeInsets.only(left: 10, right: 10));
}

buttonBgWithPrimaryColor() {
  return TextButton.styleFrom(
      backgroundColor: Palette.primaryColor,
      primary: Palette.white,
      minimumSize: const Size.fromHeight(50),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15))));
}

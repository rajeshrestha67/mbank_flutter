import 'package:flutter/cupertino.dart';

import '../../configs/Palette.dart';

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

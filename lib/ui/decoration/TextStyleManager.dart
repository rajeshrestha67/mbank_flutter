import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:mbank_app_flutter/configs/Strings.dart';

import '../../configs/Palette.dart';

class TextStyleManager{
 static TextStyle getRegularTextStyleColorWhite() {
    return  const TextStyle(
        color: Palette.white,
        fontFamily: Strings.fontFamily,
      fontWeight: FontWeight.w600
    );
  }

  /*static TextStyle getMediumFontStyle(Color textColor){
    Color txtColor = Palette.white;
    return  const TextStyle(
        color: textColor,
        fontFamily: Strings.fontFamily,
        fontWeight: FontWeight.w800
    );
  }
*/
}
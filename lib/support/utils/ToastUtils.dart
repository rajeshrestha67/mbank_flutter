import 'package:fluttertoast/fluttertoast.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class Toastutils {

  /*showToast( String message) {
    Fluttertoast.showToast(msg: message, toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: Palette.toastColor,
    textColor: Palette.toastTextColor);
  }*/
 static showToast(String message) {
    Fluttertoast.showToast(msg: message, toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Palette.toastColor,
        textColor: Palette.toastTextColor);
  }
}
import 'dart:ffi';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceManager {
  static const String isWalkthroughShown = "isWalkthroughShown";
  static const String oauth = "oauth";

  static getBoolValue(String key, bool defaultValue) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getBool(key) ?? defaultValue;
  }

  static setWalkthroughShown(bool status) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setBool(isWalkthroughShown, status);
  }

  static getWalkthroughShown() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(isWalkthroughShown) ?? false;
  }

  /*static getWalkthroughShown() async {
    bool value = await getBoolValue(isWalkthroughShown, false);
    return value;
  }*/
}

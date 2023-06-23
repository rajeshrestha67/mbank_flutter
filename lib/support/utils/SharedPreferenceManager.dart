import 'dart:convert';

import 'package:mbank_app_flutter/network/apiResponse/OAuth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceManager {
  static const String isWalkthroughShown = "isWalkthroughShown";
  static const String oauth = "oauth";

  static Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  static Future<void> clear() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
  }

  static getBoolValue(String key, bool defaultValue) async {
    return (await prefs).getBool(key) ?? defaultValue;
  }

  static setWalkthroughShown(bool status) async {
    (await prefs).setBool(isWalkthroughShown, status);
  }

  static getWalkthroughShown() async {
    return (await prefs).getBool(isWalkthroughShown) ?? false;
  }

  // static getWalkthroughShown() async => await getBoolValue(isWalkthroughShown, false);

  static setOAuth(OAuth oAuth) async {
    (await prefs).setString(oauth, jsonEncode(oAuth));
  }

  static Future<OAuth?> getOAuth() async {
    String oAuthData = (await prefs).getString(oauth) ?? '';
    if (oAuthData.isNotEmpty) {
      Map json = jsonDecode(oAuthData);
      var oAuth = OAuth.fromJson(json);
      return oAuth;
    } else {
      return null;
    }
  }
}

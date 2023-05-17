import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceManager {
  static String isWalkthroughShown = "isWalkthroughShown";
  static String oauth = "oauth";

  static setWalkthroughShown(bool status) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(isWalkthroughShown, status);
  }

  static getWalkthroughShown() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return  prefs.getBool(isWalkthroughShown) ?? false;
  }
}

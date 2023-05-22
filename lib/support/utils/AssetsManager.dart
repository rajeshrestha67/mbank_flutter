import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

class AssetsManager {

  static String getIconDir() {
    return 'assets/icons/';
  }

  static String getAssetFilePath() {
    String assetFilePath = "";
    if (AppConstants.assetDir.isNotEmpty) {
      assetFilePath = 'assets/${AppConstants.assetDir}/';
    } else {
      assetFilePath = 'assets/default';
    }
    return assetFilePath;
  }

  //assets/aarati/ic_launcher.png
  static String getAppIcon() {
    String assetFilePath = "";
    if (AppConstants.assetDir.isNotEmpty) {
      assetFilePath = 'assets/${AppConstants.assetDir}/ic_launcher.png';
    } else {
      assetFilePath = 'assets/default/ic_launcher.png';
    }
    return assetFilePath;
  }
}

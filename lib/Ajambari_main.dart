import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/main_common.dart';

import 'FlavorConfig.dart';
import 'network/ApiConstants.dart';

void main() {
  String clientId = "N1SO5683W5";
  String clientSecret = "118160";
  String baseUrl = "https://www.mbank.com.np/";
  String copyRight = "";
  String appName = "";

  final ajambariConfig = FlavorConfig(
    clientId: ApiConstants.isProductionMode ? clientId : UatCreds.clientId,
    clientSecret: ApiConstants.isProductionMode ? clientSecret : UatCreds.clientSecret,
    baseUrl: ApiConstants.isProductionMode ? baseUrl : UatCreds.baseUrl,
    assetDir: 'ajambari',
    primaryColor: const Color(0xFF054ca4),
    secondaryColor: const Color(0xFF076eee),
    accentColor: const Color(0xFFe24048),
    copyrightName:  copyRight,
    appName: appName,
  );


  mainCommon(ajambariConfig);
}

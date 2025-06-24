import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/main_common.dart';
import 'FlavorConfig.dart';
import 'network/ApiConstants.dart';

void main() {
  // String clientId = "H6FXNHXS61";
  // String clientSecret = "175391";

  String clientId = "CPP7YLRJ97";
  String clientSecret = "151666";
  String baseUrl = "https://www.mbank.com.np/";
  String copyRight = "";
  String appName = "";

  final config = FlavorConfig(
      clientId: ApiConstants.isProductionMode ? clientId : UatCreds.clientId,
      clientSecret:
          ApiConstants.isProductionMode ? clientSecret : UatCreds.clientSecret,
      baseUrl: ApiConstants.isProductionMode ? baseUrl : UatCreds.baseUrl,
      assetDir: 'mbank',
      primaryColor: const Color(0xFF07b66c),
      secondaryColor: const Color(0xFF07b66c),
      accentColor: const Color(0xFF07b66c),
      copyrightName: copyRight,
      appName: appName);

  mainCommon(config);
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/core/presentation/main_common.dart';

import '../flavor/flavors.dart';
import '../flavor/FlavorConfig.dart';
import '../../network/ApiConstants.dart';

void main() {
  F.appFlavor = Flavor.pokhararoyal;
  String clientId = "2TGVTB53GC";
  String clientSecret = "118707";
  String baseUrl = "https://www.mbank.com.np/";
  String copyRight = "";
  String appName = "";

  final pokharaRoyalConfig = FlavorConfig(
    clientId: ApiConstants.isProductionMode ? clientId : UatCreds.clientId,
    clientSecret:
        ApiConstants.isProductionMode ? clientSecret : UatCreds.clientSecret,
    baseUrl: ApiConstants.isProductionMode ? baseUrl : UatCreds.baseUrl,
    assetDir: 'pokharaRoyal',
    primaryColor: const Color(0xFF07b66c),
    secondaryColor: const Color(0xFF07b66c),
    accentColor: const Color(0xFF07b66c),
    copyrightName:  copyRight,
    appName: appName,
  );

  mainCommon(pokharaRoyalConfig);
}

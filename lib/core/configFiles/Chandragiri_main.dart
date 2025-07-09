import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/core/presentation/main_common.dart';
import '../flavor/flavors.dart';
import '../flavor/FlavorConfig.dart';
import '../../network/ApiConstants.dart';

void main() {
  F.appFlavor = Flavor.chandragiri;
  String clientId = "JGUPGKBN2M";
  String clientSecret = "205249";
//Imiliya
//   String clientId = "G1WCOE56NC";
//   String clientSecret = "217011";

  ///suryadarshan
  // String clientId = "CPP7YLRJ97";
  // String clientSecret = "151666";

  String baseUrl = "https://www.mbank.com.np/";
  String copyRight = "© Chandragiri Saving and Credit Cooperative Ltd. All "
      "Right Reserved.";
  String appName = "Chandragiri mBank";

  final chandragiriConfig = FlavorConfig(
    clientId: ApiConstants.isProductionMode ? clientId : UatCreds.clientId,
    clientSecret:
        ApiConstants.isProductionMode ? clientSecret : UatCreds.clientSecret,
    baseUrl: ApiConstants.isProductionMode ? baseUrl : UatCreds.baseUrl,
    assetDir: 'chandragiri',
    primaryColor: const Color(0xFF07b66c),
    secondaryColor: const Color(0xFF07b66c),
    accentColor: const Color(0xffdd7643),
    copyrightName:  copyRight,
    appName: appName,
  );

  mainCommon(chandragiriConfig);
}

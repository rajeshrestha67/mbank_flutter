import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:mbank_app_flutter/FlavorConfig.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/RouteGenerator.dart';

void mainCommon(FlavorConfig flavorConfig) {
  configureFlavorData(flavorConfig);

  runApp(GetMaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: RouteConstants.home,
    onGenerateRoute: RouteGenerator.generateRoute,
    navigatorKey: NavigationService.navigatorKey,
  ));
}

void configureFlavorData(FlavorConfig flavorConfig) {
  AppConstants.baseUrl = flavorConfig.baseUrl;
  AppConstants.clientSecret = flavorConfig.clientSecret;
  AppConstants.clientId = flavorConfig.clientId;
  AppConstants.assetDir = flavorConfig.assetDir;

 // Palette.primaryColor = flavorConfig.primaryColor;
}

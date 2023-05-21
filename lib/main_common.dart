import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:mbank_app_flutter/FlavorConfig.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/ConfigConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/RouteGenerator.dart';

void mainCommon(FlavorConfig flavorConfig) {

  ConfigConstants.clientSecret = flavorConfig.clientSecret;
  ConfigConstants.clientId = flavorConfig.clientId;

  runApp(GetMaterialApp(
    title: flavorConfig.appTitle,
    theme: flavorConfig.theme,
    debugShowCheckedModeBanner: false,
    initialRoute: RouteConstants.home,
    onGenerateRoute: RouteGenerator.generateRoute,
    navigatorKey: NavigationService.navigatorKey,
  ));
}

/*
theme: ThemeData(
primaryColor: Palette.primaryColor,
accentColor: Palette.accentColor,
),*/

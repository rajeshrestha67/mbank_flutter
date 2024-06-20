// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:get/get.dart';
// import 'package:mbank_app_flutter/FlavorConfig.dart';
// import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
// import 'package:mbank_app_flutter/support/NavigationService.dart';
// import 'package:mbank_app_flutter/support/RouteContants.dart';
// import 'package:mbank_app_flutter/support/RouteGenerator.dart';
// import 'package:mbank_app_flutter/l10n/l10n.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:mbank_app_flutter/theme/darkTheme.dart';
// import 'package:mbank_app_flutter/theme/themeData.dart';
// import 'package:mbank_app_flutter/theme/themeController.dart';
// import 'configs/Palette.dart';
//
// import 'localeController.dart';
//
// void mainCommon(FlavorConfig flavorConfig) {
//   configureFlavorData(flavorConfig);
//
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final LocaleController localeController = Get.put(LocaleController());
//     final ThemeController themeController = Get.put(ThemeController());
//
//     return Obx(() {
//       return GetMaterialApp(
//         debugShowCheckedModeBanner: false,
//         initialRoute: RouteConstants.home,
//         onGenerateRoute: RouteGenerator.generateRoute,
//         navigatorKey: NavigationService.navigatorKey,
//
//         theme: lightTheme,
//         darkTheme: darkTheme,
//         themeMode: themeController.themeMode.value,
//
//         localizationsDelegates: const [
//           AppLocalizations.delegate,
//           GlobalMaterialLocalizations.delegate,
//           GlobalWidgetsLocalizations.delegate,
//           GlobalCupertinoLocalizations.delegate,
//         ],
//         supportedLocales: L10n.all,
//         locale: localeController.locale.value,
//       );
//     });
//   }
// }
//
// void configureFlavorData(FlavorConfig flavorConfig) {
//   AppConstants.baseUrl = flavorConfig.baseUrl;
//   AppConstants.clientSecret = flavorConfig.clientSecret;
//   AppConstants.clientId = flavorConfig.clientId;
//   AppConstants.assetDir = flavorConfig.assetDir;
//   Palette.primaryColor = flavorConfig.primaryColor;
//   Palette.secondaryColor = flavorConfig.secondaryColor;
//   Palette.accentColor = flavorConfig.accentColor;
// }

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/FlavorConfig.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/RouteGenerator.dart';
import 'package:mbank_app_flutter/l10n/l10n.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/theme/themeData.dart';
import 'package:mbank_app_flutter/theme/themeController.dart';
import 'configs/Palette.dart';

import 'localeController.dart';

void mainCommon(FlavorConfig flavorConfig) {
  configureFlavorData(flavorConfig);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final LocaleController localeController = Get.put(LocaleController());
    final ThemeController themeController = Get.put(ThemeController());

    return Obx(() {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: RouteConstants.home,
        onGenerateRoute: RouteGenerator.generateRoute,
        navigatorKey: NavigationService.navigatorKey,

        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeController.themeMode.value,

        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: L10n.all,
        locale: localeController.locale.value,
      );
    });
  }
}

void configureFlavorData(FlavorConfig flavorConfig) {
  AppConstants.baseUrl = flavorConfig.baseUrl;
  AppConstants.clientSecret = flavorConfig.clientSecret;
  AppConstants.clientId = flavorConfig.clientId;
  AppConstants.assetDir = flavorConfig.assetDir;
  Palette.primaryColor = flavorConfig.primaryColor;
  Palette.secondaryColor = flavorConfig.secondaryColor;
  Palette.accentColor = flavorConfig.accentColor;
}

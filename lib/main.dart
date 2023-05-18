import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/RouteContants.dart';
import 'package:mbank_app_flutter/support/RouteGenerator.dart';
import 'package:mbank_app_flutter/ui/authentication/register/RegisterView.dart';


//   runApp(GetMaterialApp(
//     theme: ThemeData(
//       primaryColor: Palette.primaryColor,
//       accentColor: Palette.accentColor,
//     ),
//     debugShowCheckedModeBanner: false,
//     initialRoute: RouteConstants.home,
//     onGenerateRoute: RouteGenerator.generateRoute,
//     navigatorKey: NavigationService.navigatorKey,
//   ));
// }

/*
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Skeleton Watcher',
        theme: ThemeData(tex
          // Use the old theme but apply the following three changes
            textTheme: Theme.of(context).textTheme.apply(
                fontFamily: 'Open Sans',
                bodyColor: Colors.white,
                displayColor: Colors.white)),
        home: HomeView());
  }
}*/

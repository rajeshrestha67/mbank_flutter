import 'package:flutter/material.dart';

class NavigationService {
  static GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();
}
void navigateToPage(BuildContext context, Widget nextPage) {
  FocusManager.instance.primaryFocus?.unfocus(); // Close keyboard
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => nextPage),
  );
}
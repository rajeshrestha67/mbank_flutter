import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:mbank_app_flutter/l10n/app_localizations.dart';
export 'package:mbank_app_flutter/l10n/app_localizations.dart';


extension BuildContextExtensions on BuildContext{
  AppLocalizations get localizations => AppLocalizations.of(this)!;

  DefaultTextStyle get defaultTextStyle => DefaultTextStyle.of(this);

  MediaQueryData get mediaQuery => MediaQuery.of(this);

  NavigatorState get navigator => Navigator.of(this);

  FocusScopeNode get focusScope => FocusScope.of(this);

  ScaffoldState get scaffold => Scaffold.of(this);

  ScaffoldMessengerState get scaffoldMessenger => ScaffoldMessenger.of(this);

}

extension ThemeModeExtension on BuildContext {
  bool get isLightMode => Theme.of(this).brightness == Brightness.light;
}

extension ThemeColorExtensions on BuildContext {

  /*
  Color scheme
   */
  ColorScheme get colorScheme => Theme.of(this).colorScheme;



  Color get primaryColor => colorScheme.primary;
  Color get primaryContainerColor => colorScheme.onPrimaryContainer;
  Color get onPrimaryColor => colorScheme.onPrimary;
  Color get backgroundColor => colorScheme.background;
  Color get surfaceColor => colorScheme.surface;
  Color get onSurfaceColor => colorScheme.onSurface;
  Color get secondaryColor => colorScheme.secondary;
  Color get errorColor => colorScheme.error;
  Color get onErrorColor => colorScheme.onError;

  Color get shadowColor => Theme.of(this).shadowColor;

  /*
  text Theme
   */
  TextTheme get textTheme => Theme.of(this).textTheme;

  Color? get smallTextColor => textTheme.bodySmall?.color  ?? Palette.textColor;
  Color get regularTextColor => textTheme.bodyMedium?.color ?? Palette.textColor;
  Color? get largeTextColor => textTheme.bodyLarge?.color  ?? Palette.textColor;

  Color get ltGreyTextColor => textTheme.bodyLarge?.color  ?? Palette.textColor;


  /*
  icon theme
   */
  IconThemeData get iconTheme => Theme.of(this).iconTheme;

  Color get iconColor => iconTheme.color ?? Palette.iconColor;



}

extension PhoneCallExtension on BuildContext {
  Future<void> makePhoneCall(String phoneNumber) async {
    if (phoneNumber.isEmpty) {
      // Show a message if the phone number is empty
      ScaffoldMessenger.of(this).showSnackBar(
        SnackBar(
          content: Text('Phone number is not available.'),
          backgroundColor: Colors.red[300],
        ),
      );
      return;
    }

    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(this).showSnackBar(
        SnackBar(
          content: Text('Could not place the call.'),
          backgroundColor: Colors.red[300],
        ),
      );
    }
  }
}

extension DatePickerExtension on BuildContext {
  Future<DateTime?> selectDate({
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
  }) async {
    // Set default values for the parameters
    final DateTime now = DateTime.now();
    final DateTime initial = initialDate ?? now;
    final DateTime start = firstDate ?? DateTime(1950);
    final DateTime end = lastDate ?? DateTime(2101);

    // Show the date picker and return the selected date
    final DateTime? picked = await showDatePicker(
      context: this,
      initialDate: initial,
      firstDate: start,
      lastDate: end,
    );

    return picked;
  }
}
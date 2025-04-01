import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
export 'package:flutter_gen/gen_l10n/app_localizations.dart';

extension BuildContextExtensions on BuildContext{
  AppLocalizations get localizations => AppLocalizations.of(this)!;

  DefaultTextStyle get defaultTextStyle => DefaultTextStyle.of(this);

  MediaQueryData get mediaQuery => MediaQuery.of(this);

  NavigatorState get navigator => Navigator.of(this);

  FocusScopeNode get focusScope => FocusScope.of(this);

  ScaffoldState get scaffold => Scaffold.of(this);

  ScaffoldMessengerState get scaffoldMessenger => ScaffoldMessenger.of(this);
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
    final DateTime start = firstDate ?? DateTime(2000);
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
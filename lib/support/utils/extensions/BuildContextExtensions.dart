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
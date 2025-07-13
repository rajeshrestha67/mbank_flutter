import 'package:flutter/foundation.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:flutter_native_contact_picker/model/contact.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';

class ContactPickerService {
  final FlutterNativeContactPicker _contactPicker = FlutterNativeContactPicker();
  late AppLocalizations localizations;

  ContactPickerService({required this.localizations});

  Future<String?> pickContact() async {
    try {
      final Contact? contact = await _contactPicker.selectContact();

      if (contact != null && contact.phoneNumbers != null && contact.phoneNumbers!.isNotEmpty) {
        final selectedNumber = contact.phoneNumbers!.first;
        return _cleanPhoneNumber(selectedNumber);
      } else {
        return null;
      }
    } catch (e) {
      debugPrint("Error picking contact: $e");
      return null;
    }
  }
  String _cleanPhoneNumber(String phoneNumber) {
    return phoneNumber.replaceAll(localizations.countryExtensionCodePhoneNumber, '').replaceAll('-', '');
  }
}
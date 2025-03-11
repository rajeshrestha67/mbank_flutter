import 'package:flutter/foundation.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:flutter_native_contact_picker/model/contact.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ContactPickerService {
  final FlutterNativeContactPicker _contactPicker = FlutterNativeContactPicker();
  late AppLocalizations localizations;

  ContactPickerService({required this.localizations});

  // Method to pick a contact and return the selected phone number
  Future<String?> pickContact() async {
    try {
      final Contact? contact = await _contactPicker.selectContact();

      // If a contact is selected and it has phone numbers
      if (contact != null && contact.phoneNumbers != null && contact.phoneNumbers!.isNotEmpty) {
        final selectedNumber = contact.phoneNumbers!.first;
        return _cleanPhoneNumber(selectedNumber); // Return the first phone number
      } else {
        return null; // No phone number available
      }
    } catch (e) {
      debugPrint("Error picking contact: $e");
      return null;
    }
  }
  // Helper method to remove hyphens from the phone number
  String _cleanPhoneNumber(String phoneNumber) {
    return phoneNumber.replaceAll(localizations.countryExtensionCodePhoneNumber, '').replaceAll('-', ''); // Remove all hyphens
  }
}
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/Extensions.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackages.dart';

class GenericInternetPackgesItemView extends StatelessWidget {
  final InternetGenericPackages packagesDetails;
  const GenericInternetPackgesItemView({super.key, required this.packagesDetails});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18, // Avatar size
            backgroundColor: Palette.primaryColor, // Background color
            child: Text(
              (packagesDetails.label ?? "").getLetterInitials(), // Using the extension
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text("${packagesDetails.label ?? ''} [${context.localizations.npr} ${packagesDetails.amount}]",
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

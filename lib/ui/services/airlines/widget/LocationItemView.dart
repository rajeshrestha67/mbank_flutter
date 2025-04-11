import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesLocationsResponse.dart';

class LocationItemView extends StatelessWidget {
  final AirlinesLocationDetails locationDetails;

  const LocationItemView({super.key, required this.locationDetails});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Row(
        children: [
          const SizedBox(width: margin),
          Flexible(
            child: Text(
              locationDetails.sectorName!,
              style: regularTextStyle(Palette.textColor, false),
            ),
          ),
          //const DottedDivider(height: 1, color: Palette.dividerColor),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

class BusSewaLocationItemView extends StatelessWidget {
  final String locationName;

  const BusSewaLocationItemView({super.key, required this.locationName});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Row(
        children: [
          const SizedBox(width: margin),
          Flexible(
            child: Text(
              locationName ?? "",
              style: regularTextStyle(Palette.textColor, false),
            ),
          ),
          //const DottedDivider(height: 1, color: Palette.dividerColor),
        ],
      ),
    );
  }
}
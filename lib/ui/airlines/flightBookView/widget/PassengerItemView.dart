import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';

class PassengerItemView extends StatefulWidget {
  const PassengerItemView({super.key});

  @override
  State<PassengerItemView> createState() => _PassengerItemViewState();
}

class _PassengerItemViewState extends State<PassengerItemView> {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: padding),
        Text(
          "Rajesh Shrestha  (Adult)",
          style: regularTextStyle(Palette.textColorBlack, true),
        ),
        Text(
          "Nepalese",
          style: smallTextStyle(Palette.textColor),
        ),Text(
          "Lorem ipsum , lore ipsum",
          style: smallTextStyle(Palette.textColor),
        ),
        const SizedBox(height: padding),
        const DottedDivider(height: 1, color: Palette.dividerColor)
      ],
    ));
  }
}

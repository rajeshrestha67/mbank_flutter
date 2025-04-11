import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/PassengerDetailPojo.dart';

class PassengerItemView extends StatefulWidget {
  final PassengerDetailPojo passengerDetailPojo;
  const PassengerItemView({super.key, required this.passengerDetailPojo});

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
          "${widget.passengerDetailPojo.fullName} (${widget.passengerDetailPojo.passengerType})",
          style: regularTextStyle(Palette.textColorBlack, true),
        ),
        Text(
          "${widget.passengerDetailPojo.nationality?.nationalityName}",
          style: smallTextStyle(Palette.textColor),
        ),Text(
          "${widget.passengerDetailPojo.remarks}",
          style: smallTextStyle(Palette.textColor),
        ),
        const SizedBox(height: padding),
        const DottedDivider(height: 1, color: Palette.dividerColor)
      ],
    ));
  }
}

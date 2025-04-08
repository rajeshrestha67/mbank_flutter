import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripSeatLayout.dart';

class BusSewaSeatSelectionItemView extends StatefulWidget {
  final BusSewaTripSeatLayout seatDetails;
  final List<String> selectedSeatsList;
  final Function(String) onSeatTap;
  const BusSewaSeatSelectionItemView({super.key, required this.seatDetails, required this.selectedSeatsList, required this.onSeatTap});

  @override
  State<BusSewaSeatSelectionItemView> createState() => _BusSewaSeatSelectionItemViewState();
}

class _BusSewaSeatSelectionItemViewState extends State<BusSewaSeatSelectionItemView> {
  @override
  Widget build(BuildContext context) {
    final isHidden = widget.seatDetails.displayName == "na" &&
        widget.seatDetails.bookingStatus == "na";
    final isSelected = widget.selectedSeatsList.contains(widget.seatDetails.displayName);

    final isSeatBooked = widget.seatDetails.bookingStatus == "Yes";
    var imageAsset = isSeatBooked
        ? "assets/icons/ic_SelectSeat.png"
        : "assets/icons/ic_seat.png";

    var seatColor = isSeatBooked ? Colors.grey : isSelected ? Colors.green : Colors.grey;

    return GestureDetector(
      onTap: () {
        widget.onSeatTap(widget.seatDetails.displayName ?? "");
      },
      child: isHidden
          ? const SizedBox.shrink()
          : Column(
              children: [
                Image.asset(
                  imageAsset,
                  height: 35,
                  width: 35,
                  color: seatColor,
                ),
                Text(
                  widget.seatDetails.displayName ?? "",
                  style: extraSmallTextStyle(Palette.black),
                ),
              ],
            ),
    );
  }
}
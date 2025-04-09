import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/ButtonStyle.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaSeatBooking/BusSewaSeatBookingDetails.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class BusSewaShowBoardingView extends StatefulWidget {
  final BusSewaSeatBookingDetails bookingSeatDetails;
  final Function(String) onSelectBoardingPoint;
  const BusSewaShowBoardingView({super.key, required this.onSelectBoardingPoint, required this.bookingSeatDetails});

  @override
  State<BusSewaShowBoardingView> createState() => _BusSewaShowBoardingViewState();
}

class _BusSewaShowBoardingViewState extends State<BusSewaShowBoardingView> {
  late AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return Container(
      color: Palette.white,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(padding),
        child: Column(
          children: [
            closeBtn(),
            Align(
              alignment: Alignment.topLeft,
              child: Text(localizations.selectBoardingPoint,
                style: mediumTextStyle(Palette.textColor, false),
              ),
            ),
            const SizedBox(height: padding),
            Expanded(child: boardingPointListView()),
            const SizedBox(height: padding),
            cancelActionView(),
            const SizedBox(height: padding),
          ],
        ),
      ),
    );
  }
  Widget boardingPointListView() {
    final boardingPoints = widget.bookingSeatDetails.boardingPoints;

    return (boardingPoints?.isNotEmpty ?? false)
        ? ListView.builder(
      itemCount: boardingPoints!.length,
      itemBuilder: (context, index) {
        final point = boardingPoints[index];
        return InkWell(
          onTap: () {
            widget.onSelectBoardingPoint(point);
            Navigator.pop(context);
          },
          child: Container(
            padding: const EdgeInsets.all(smallPadding),
            margin: const EdgeInsets.all(extraSmallPadding),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.black,
                  width: 0.5,
                )
            ),
            child: Text(
              point.toString(), // You might want to use point.name or similar
              style: regularTextStyle(Palette.black, false),
            ),
          ),
        );
      },
    )
        : const NoDataFoundView();
  }
  Widget cancelActionView() {
    return AppButton(
        text: localizations.cancel,
        buttonStyle: ButtonStyleEnum.stroke,
        onPressed: () {
          Navigator.pop(context);
        });
  }

  Widget closeBtn() {
    return Align(
      alignment: Alignment.topRight,
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Image.asset(
          "assets/icons/ic_close_solid.png",
          height: 25,
          width: 25,
          color: Palette.iconColor,
        ),
      ),
    );
  }
}

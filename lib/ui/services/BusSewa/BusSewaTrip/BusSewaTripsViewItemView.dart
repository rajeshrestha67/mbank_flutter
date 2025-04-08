
import 'package:cached_network_image/cached_network_image.dart' show CachedNetworkImage;
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripDetails.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaRequestPojo.dart';

class BusSewaTripsViewItemView extends StatelessWidget {
  final BusSewaTripDetails details;
  final BusSewaRequestPojo? busSeweRequestPojo;
  const BusSewaTripsViewItemView({super.key, required this.details, this.busSeweRequestPojo});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Palette.white,
      child: Padding(
          padding: EdgeInsets.all(halfMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titlePrice(context),
            SizedBox(height: halfMargin),
            SeatInfoTime(),
            SizedBox(height: halfMargin),
            DottedDivider(color: Palette.grey,),
            SizedBox(height: halfMargin),
            busFacility()
          ],
        ),
      ),
    );
  }
  Widget titlePrice(BuildContext context){
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: EdgeInsets.all(extraSmallPadding),
            child: CachedNetworkImage(
              imageUrl: "${AppConstants.baseUrl}${AppConstants.serviceImage}${busSeweRequestPojo?.services.icon}" ?? "",
              height: 24,
              width: 24,
              color: Palette.primaryColor,
              placeholder: (context, url) => Image.asset('assets/icons/ic_image_placeholder.png'),
              errorWidget: (context, url, error) => Image.asset('assets/icons/ic_image_placeholder.png'),
            ),
          ),
        ),
        SizedBox(width: halfMargin),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                details.operator ?? "",
                maxLines: 2,
                style: regularTextStyle(Palette.black,false),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.all(extraSmallPadding), // Optional padding
                child: Text(
                  details.busType ?? "",
                  style: extraSmallTextStyle(Palette.black),
                ),
              )
            ],
          ),
        ),
        SizedBox(width: halfMargin),
        Text("${localizations.npr}${details.ticketPrice}",style: regularTextStyle(Palette.black, true),)
      ],
    );
  }
  Widget SeatInfoTime() {
    int totalSeat = 0;
    int availableSeat = 0;
    for (var seat in details.seatLayout ?? []) {
      if (seat.displayName != "na") {
        totalSeat += 1;
      }
      if (seat.displayName != "na" && seat.bookingStatus == "No") {
        availableSeat += 1;
      }
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("${availableSeat.toString()} Seat Available",style: regularTextStyle(Palette.black, false),),
          Text("Total Seat: ${totalSeat.toString()}",style: regularTextStyle(Palette.black, false)),
        ]),
        Column(
          children: [
            Text("Departure",style: regularTextStyle(Palette.black, false)),
            Text(details.departureTime ?? "",style: regularTextStyle(Palette.black, false))
        ]
        ),
      ],
    );
  }
  Widget busFacility() {
    String amenitiesText = (details.amenities?.isNotEmpty ?? false)
        ? details.amenities!.join(", ")
        : "No amenities available";
    return Text(amenitiesText);
  }
}

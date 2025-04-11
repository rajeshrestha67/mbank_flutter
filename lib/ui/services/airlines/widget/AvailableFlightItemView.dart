import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesFlightAvailabilityResponse.dart';

class AvailableFlightItemView extends StatefulWidget {
  final Availability flightAvailability;

  const AvailableFlightItemView({super.key, required this.flightAvailability});

  @override
  State<AvailableFlightItemView> createState() => _AvailableFlightItemViewState();
}

class _AvailableFlightItemViewState extends State<AvailableFlightItemView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(halfPadding),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    airlinesLogo("${AppConstants.baseUrl}${ApiConstants.airlinesImageEndpoint}${widget.flightAvailability.airlineImage}"),
                    Text(widget.flightAvailability.airline ?? "", style: regularTextStyle(Palette.textColor, true)),
                    const SizedBox(height: halfPadding),
                    departureAndArrivalTime(),
                    const SizedBox(height: halfPadding),
                    Row(
                      children: [
                        Image.asset("assets/icons/ic_clock.png", height: 12, width: 12, color: Palette.iconColor),
                        const SizedBox(width: 4),
                        Text(DateTimeUtility.subtractTime(widget.flightAvailability.departureTime ?? "", widget.flightAvailability.arrivalTime ?? ""),
                            style: regularTextStyle(Palette.textColor, false)),
                        const SizedBox(width: halfPadding),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Image.asset(
                            "assets/icons/ic_star.png",
                            height: 12,
                            width: 12,
                            color: Palette.iconColor,
                          ),
                        ),
                        Text("Class", style: regularTextStyle(Palette.textColor, false)),
                        const SizedBox(width: halfPadding),
                        Text(widget.flightAvailability.flightClassCode ?? ""),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Image.asset(
                          "assets/icons/ic_luggage.png",
                          height: 13,
                          width: 13,
                          color: Palette.iconColor,
                        ),
                        Text("Total Luggage: ${widget.flightAvailability.freeBaggage}", style: regularTextStyle(Palette.textColor, false)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const SizedBox(height: 4),

                    //
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("${widget.flightAvailability.currency} ${widget.flightAvailability.totalFare}",
                        style: semiMediumTextStyle(Palette.textColor, true)),
                    const SizedBox(height: halfPadding),
                    Text(" ${isRefundable(widget.flightAvailability.refundable ?? "F")}", style: smallTextStyle(Palette.textColor)),
                    cashbackView()
                  ],
                ),
              ],
            ),
            SizedBox(height: halfPadding),
            const Divider(height: 1, color: Palette.dividerColor)
          ],
        ),
      ),
    );
  }
  Widget cashbackView(){
    return(widget.flightAvailability.cashBack != null)
        ? Row(
      children: [
        Text("Cashback", style: smallTextStyle(Palette.textColor)),
        Text("${widget.flightAvailability.currency} ${getCashback(widget.flightAvailability.cashBack)}",
            style: smallTextStyle(Palette.textColor)),
      ],
    )
        : const SizedBox.shrink();
  }

  String getCashback(String cashback) {
    if (cashback.isNotEmpty && cashback != "null") {
      return cashback;
    } else {
      return "0.0";
    }
  }

  String isRefundable(String refundCode) {
    if (refundCode.toLowerCase() == "f") {
      return "Non-Refundable";
    } else {
      return "Refundable";
    }
  }

  Widget airlinesLogo(String url) {
    return CachedNetworkImage(
      width: 100,
      height: 30,
      imageUrl: url,
      fadeInDuration: const Duration(milliseconds: 300),
      placeholder: (context, url) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
      errorWidget: (context, url, error) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
    );
  }

  Widget departureAndArrivalTime() {
    return Row(
      children: [
        Text(widget.flightAvailability.departureTime ?? ""),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Image.asset("assets/icons/ic_plane.png", height: 15, width: 15),
        ),
        Text(widget.flightAvailability.arrivalTime ?? ""),
      ],
    );
  }
}

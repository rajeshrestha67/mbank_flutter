import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/airlines/AirlinesArrivalFlightListView.dart';
import 'package:mbank_app_flutter/ui/airlines/AirlinesTripDetailView.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/pojo/FlightRequestPojo.dart';
import 'package:mbank_app_flutter/ui/airlines/widget/AvailableFlightItemView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

import '../../configs/Dimens.dart';

class AirlinesDepartureFlightListView extends StatefulWidget {
  //detail = airlinesFlightAvailabilityDetail
  final Detail availableFlights;

  final FlightRequestPojo flightRequestPojo;

  const AirlinesDepartureFlightListView({super.key, required this.availableFlights, required this.flightRequestPojo});

  @override
  State<AirlinesDepartureFlightListView> createState() => _AirlinesDepartureFlightListViewState();
}

class _AirlinesDepartureFlightListViewState extends State<AirlinesDepartureFlightListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Departure Flights"),
            Padding(
              padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Card(
                  color: Palette.backgroundColor,
                  child: Padding(
                    padding: const EdgeInsets.all(padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        departureFlightList(),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget departureFlightList() {
    List<Availability> flightList = widget.availableFlights.flightAvailability?.outbound?.availability ?? [];
    return Expanded(
      child: ListView.builder(
        itemCount: flightList.length,
        itemBuilder: (context, index) {
          return InkWell(
            child: AvailableFlightItemView(flightAvailability: flightList[index]),
            onTap: () {
              Availability departureFlight = flightList[index];
              widget.flightRequestPojo.departureFlight= departureFlight;
              if (widget.flightRequestPojo.isRoundTrip) {
                navigateToPage(
                    context,
                    AirlinesArrivalFlightListView(
                      availableFlights: widget.availableFlights,
                      flightRequestPojo: widget.flightRequestPojo,
                    ));
              } else {
                navigateToPage(
                    context,
                    AirlinesTripDetailView(
                      flightRequestPojo: widget.flightRequestPojo,
                    ));
              }
            },
          );
        },
      ),
    );
  }
}

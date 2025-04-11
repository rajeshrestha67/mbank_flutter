import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/airlines/AirlinesTripDetailView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/FlightRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/widget/AvailableFlightItemView.dart';


class AirlinesArrivalFlightListView extends StatefulWidget {
  //detail = airlinesFlightAvailabilityDetail
  final Detail availableFlights;
  final FlightRequestPojo flightRequestPojo;

  const AirlinesArrivalFlightListView({super.key, required this.availableFlights, required this.flightRequestPojo});

  @override
  State<AirlinesArrivalFlightListView> createState() => _AirlinesArrivalFlightListViewState();
}

class _AirlinesArrivalFlightListViewState extends State<AirlinesArrivalFlightListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Arrival Flights"),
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
                        flightList(),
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

  Widget flightList() {
    List<Availability> flightList = widget.availableFlights.flightAvailability?.inbound?.availability ?? [];
    return Expanded(
      child: ListView.builder(
        itemCount: flightList.length,
        itemBuilder: (context, index) {
          return InkWell(
            child: AvailableFlightItemView(flightAvailability: flightList[index]),
            onTap: () {
              Availability arrivalFlight = flightList[index];
              widget.flightRequestPojo.arrivalFlight = arrivalFlight;
              navigateToPage(
                  context,
                  AirlinesTripDetailView(
                    flightRequestPojo: widget.flightRequestPojo,
                  ));
            },
          );
        },
      ),
    );
  }
}

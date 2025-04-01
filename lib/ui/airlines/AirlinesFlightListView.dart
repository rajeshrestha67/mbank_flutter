import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';

import '../../configs/Dimens.dart';

class AirlinesFlightListView extends StatefulWidget {
  //detail = airlinesFlightAvailabilityDetail
  final Detail availableFlights;

  const AirlinesFlightListView({super.key, required this.availableFlights});

  @override
  State<AirlinesFlightListView> createState() => _AirlinesFlightListViewState();
}

class _AirlinesFlightListViewState extends State<AirlinesFlightListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Search Location"),
            Padding(
              padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(halfPadding),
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
   return Container();
  }

}

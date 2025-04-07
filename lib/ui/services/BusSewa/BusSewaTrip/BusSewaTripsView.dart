import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaSeatSelection/BusSewaSeatSelectionView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaTrip/BusSewaTripsViewItemView.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripDetails.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class BusSewaTripsView extends StatefulWidget {
  final Services services;
  final String date;
  final String location;
  final List<BusSewaTripDetails> busSewaTripDetails;
  const BusSewaTripsView({super.key, required this.services, required this.date,required this.location,required this
      .busSewaTripDetails});

  @override
  State<BusSewaTripsView> createState() => _BusSewaTripsViewState();
}

class _BusSewaTripsViewState extends State<BusSewaTripsView> {
  @override

  Widget build(BuildContext context) {
    return ScaffoldWrapper(
        body: SafeArea(
      child: Stack(
        children: [
          CurvedToolBar(titleName: "${widget.location}"),
          Padding(
            padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(extraSmallPadding),
                child: Column(
                  children: [
                    SizedBox(height: halfMargin),
                    Text(widget.date,style: regularTextStyle(Palette.black, true)),
                    SizedBox(height: halfMargin),
                    Expanded(child: busInfoListView())
                  ], 
                ),
              ),
            ),
          )
        ],
      ),
    ));
  }
  Widget busInfoListView() {
    return (widget.busSewaTripDetails.isNotEmpty)
        ? ListView.builder(
          itemCount: widget.busSewaTripDetails.length,
          itemBuilder: (context, index) {
            return InkWell(
              child: BusSewaTripsViewItemView(details: widget.busSewaTripDetails[index], services: widget.services,),
              onTap: () {
                  navigateToPage(
                      context,
                      BusSewaSeatSelectionView(
                        services: widget.services,
                        selectedBusDetails: widget.busSewaTripDetails[index]
                      ));
                },
            );
          },
        )
        : const NoDataFoundView();
  }
}

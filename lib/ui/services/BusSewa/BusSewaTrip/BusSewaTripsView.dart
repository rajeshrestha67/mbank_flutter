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
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaRequestPojo.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class BusSewaTripsView extends StatefulWidget {
  final BusSewaRequestPojo busSeweRequestPojo;
  final List<BusSewaTripDetails> busSewaTripDetails;
  const BusSewaTripsView({super.key,required this
      .busSewaTripDetails, required this.busSeweRequestPojo});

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
          CurvedToolBar(titleName: "${widget.busSeweRequestPojo.fromLocation} to ${widget.busSeweRequestPojo.toLocation}"),
          Padding(
            padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
              child: Padding(
                padding: const EdgeInsets.all(extraSmallPadding),
                child: Column(
                  children: [
                    SizedBox(height: halfMargin),
                    Text(widget.busSeweRequestPojo.date ?? "",style: regularTextStyle(Palette.black, true)),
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
              child: BusSewaTripsViewItemView(details: widget.busSewaTripDetails[index], busSeweRequestPojo: widget.busSeweRequestPojo,),
              onTap: () {
                BusSewaTripDetails tripDetails = widget.busSewaTripDetails[index];
                widget.busSeweRequestPojo.busSewaTripDetails = tripDetails;
                  navigateToPage(
                      context,
                      BusSewaSeatSelectionView(busSewaRequestpjo: widget.busSeweRequestPojo,));
                },
            );
          },
        )
        : const NoDataFoundView();
  }
}

import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/ButtonStyle.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/customButton/AppButton.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/CableCarTravellerItemView.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponseDataValues.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class CableCarTravellersView extends StatefulWidget {
  final List<CableCarResponseDataValues> cableTravellersList;
  final Function(bool) didTapOnApply;
  const CableCarTravellersView({super.key, required this.cableTravellersList, required this.didTapOnApply});

  @override
  State<CableCarTravellersView> createState() => _CableCarTravellersViewState();
}

class _CableCarTravellersViewState extends State<CableCarTravellersView> {
  late AppLocalizations localizations;
  List<CableCarResponseDataValues> cableTravellersList = [];
  String? numberOfTraveller;

  @override
  void initState() {
    super.initState();
    cableTravellersList = widget.cableTravellersList;
  }

  @override
  Widget build(BuildContext context) {
    localizations = AppLocalizations.of(context)!;
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      child: Container(
        color: Palette.white,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(padding),
          child: Column(
            children: [
              closeBtn(),
              Align(
                alignment: Alignment.topLeft,
                child: Text("No. of Travellers",
                  style: mediumTextStyle(Palette.textColor, false),
                ),
              ),
              const SizedBox(height: padding),
              Expanded(child: travellersListView()),
              const SizedBox(height: padding),
              resetApplyActionView(),
              const SizedBox(height: padding),
            ],
          ),
        ),
      ),
    );
  }
  Widget travellersListView() {
    final travellers = cableTravellersList;
    return (travellers.isNotEmpty)
        ? ListView.builder(
      itemCount: travellers.length,
      itemBuilder: (context, index) {
        final data = travellers[index];
        return CableCarTravellerItemView(
            traveller: data,
            onCountChanged: (newCount) => _updatePassengerCount(index, newCount)
        );
      },
    )
        : SingleChildScrollView(child: const NoDataFoundView());
  }
  void _updatePassengerCount(int index, int count) {
    setState(() {
      cableTravellersList[index].count = count;
    });
  }
  Widget resetApplyActionView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 80,
          child: AppButton(
              text: "Reset",
              buttonStyle: ButtonStyleEnum.stroke,
              onPressed: () {
                setState(() {
                  for (var da in cableTravellersList){
                    da.count = 0;
                  }
                });
              }),
        ),
        SizedBox(width: padding,),
        Container(
          width: 100,
          child: AppButton(
              text: "Apply",
              buttonStyle: ButtonStyleEnum.filled,
              onPressed: () {
                widget.didTapOnApply(true);
                Navigator.pop(context);
              }),
        )
      ],
    );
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

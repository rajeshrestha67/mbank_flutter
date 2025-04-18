import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/BusSewaSearchList/BusSewaLocationItemView.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class BusSewaSearchLocationView extends StatefulWidget {
  final String type;
  final List<String> busSewaLocationDetailsList;
  final Function(String, String) locationDetailResult;

  const BusSewaSearchLocationView({super.key, required this.type,required this.busSewaLocationDetailsList, required this
      .locationDetailResult});

  @override
  State<BusSewaSearchLocationView> createState() => _BusSewaSearchLocationViewState();
}

class _BusSewaSearchLocationViewState extends State<BusSewaSearchLocationView> {
  final TextEditingController searchTextController = TextEditingController();
  List<String> busLocationList = [];

  @override
  void initState() {
    super.initState();
    busLocationList = widget.busSewaLocationDetailsList;
  }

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
                  color: Palette.white,
                  child: Padding(
                    padding: const EdgeInsets.all(halfPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        searchWidget(),
                        locationList(),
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

  Widget searchWidget() {
    return SizedBox(
      height: 40,
      child: TextField(
          controller: searchTextController,
          onChanged: (value) {
            filterLocationList(value);
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Palette.editTextBgColor,
            prefixIcon: const Icon(Icons.search),
            hintText: context.localizations.search,
            hintStyle: const TextStyle(
              color: Palette.hintTextColor,
              fontFamily: Strings.fontFamily,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(textFieldRadius),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
              borderRadius: BorderRadius.circular(30.0),
            ),
            contentPadding: const EdgeInsets.all(0.0),
          )),
    );
  }

  Widget locationList() {
    return (busLocationList.isNotEmpty)
        ? Expanded(
      child: ListView.builder(
        itemCount: busLocationList.length,
        itemBuilder: (context, index) {
          return InkWell(
            child: BusSewaLocationItemView(locationName: busLocationList[index],),
            onTap: () {
              widget.locationDetailResult(widget.type,busLocationList[index]);
              Navigator.pop(context);
            },
          );
        },
      ),
    )
        : const NoDataFoundView();
  }

  void filterLocationList(String query) {
    setState(() {
      if (query.isEmpty) {
        busLocationList = widget.busSewaLocationDetailsList;
      } else {
        busLocationList = widget.busSewaLocationDetailsList
            .where((location) =>
            (location ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
}
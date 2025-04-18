import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesLocationsResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/widget/LocationItemView.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';


class AirlinesLocationListView extends StatefulWidget {
  final String type;
  final List<AirlinesLocationDetails> airlinesLocationDetailsList;
  final Function(AirlinesLocationDetails, String) locationDetailResult;

  const AirlinesLocationListView({super.key, required this.type, required this.airlinesLocationDetailsList, required this.locationDetailResult});

  @override
  State<AirlinesLocationListView> createState() => _AirlinesLocationListViewState();
}

class _AirlinesLocationListViewState extends State<AirlinesLocationListView> {
  final TextEditingController searchTextController = TextEditingController();
  List<AirlinesLocationDetails> filteredAirlinesLocationList = [];

  @override
  void initState() {
    super.initState();
    filteredAirlinesLocationList = widget.airlinesLocationDetailsList;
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
    return (filteredAirlinesLocationList.isNotEmpty)
        ? Expanded(
            child: ListView.builder(
              itemCount: filteredAirlinesLocationList.length,
              itemBuilder: (context, index) {
                AirlinesLocationDetails locationDetails = filteredAirlinesLocationList[index];
                return InkWell(
                  child: LocationItemView(locationDetails: locationDetails),
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus(); // Close keyboard
                    widget.locationDetailResult(locationDetails, widget.type);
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
        filteredAirlinesLocationList = widget.airlinesLocationDetailsList;
      } else {
        filteredAirlinesLocationList = widget.airlinesLocationDetailsList
            .where((location) =>
                (location.sectorName ?? "").toLowerCase().contains(query.toLowerCase()) ||
                (location.sectorName ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
}

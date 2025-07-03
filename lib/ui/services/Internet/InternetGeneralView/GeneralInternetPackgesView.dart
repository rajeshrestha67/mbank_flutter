import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/Internet/InternetGeneralView/GeneralInternetPackgesItemView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralPackages.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class GeneralInternetPackgesView extends StatefulWidget {
  final List<InternetGeneralPackages> internetGeneralPackages;
  final Function(InternetGeneralPackages) didClickedOnPackages;
  const GeneralInternetPackgesView({super.key, required this.internetGeneralPackages, required this.didClickedOnPackages});

  @override
  State<GeneralInternetPackgesView> createState() => _GeneralInternetPackgesViewState();
}

class _GeneralInternetPackgesViewState extends State<GeneralInternetPackgesView> {
  final TextEditingController searchTextController = TextEditingController();
  List<InternetGeneralPackages> internetGeneralPackages = [];

  @override
  void initState() {
    super.initState();
    internetGeneralPackages = widget.internetGeneralPackages;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Select Package"),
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
    return (internetGeneralPackages.isNotEmpty)
        ? Expanded(
      child: ListView.builder(
        itemCount: internetGeneralPackages.length,
        itemBuilder: (context, index) {
          return InkWell(
            child: GeneralInternetPackgesItemView(packagesDetails: internetGeneralPackages[index],),
            onTap: () {
              widget.didClickedOnPackages(internetGeneralPackages[index]);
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
        internetGeneralPackages = widget.internetGeneralPackages;
      } else {
        internetGeneralPackages = widget.internetGeneralPackages
            .where((e) =>
            (e.label ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
}

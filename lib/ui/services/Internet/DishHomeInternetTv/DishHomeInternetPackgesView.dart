import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/Internet/DishHomeInternetTv/DishHomeInternetPackagesItemView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/DishHomeInternetTv/DishHomeInternetHasMapResponsePackages.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class DishHomeInternetPackgesView extends StatefulWidget {
  final List<DishHomeInternetHasMapResponsePackages> internetPackages;
  final Function(DishHomeInternetHasMapResponsePackages) didClickedOnPackages;
  const DishHomeInternetPackgesView({super.key, required this.internetPackages, required this.didClickedOnPackages});

  @override
  State<DishHomeInternetPackgesView> createState() => _DishHomeInternetPackgesViewState();
}

class _DishHomeInternetPackgesViewState extends State<DishHomeInternetPackgesView> {
  final TextEditingController searchTextController = TextEditingController();
  List<DishHomeInternetHasMapResponsePackages> internetPackages = [];

  @override
  void initState() {
    super.initState();
    internetPackages = widget.internetPackages;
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
    return (internetPackages.isNotEmpty)
        ? Expanded(
      child: ListView.builder(
        itemCount: internetPackages.length,
        itemBuilder: (context, index) {
          return InkWell(
            child: DishHomeInternetPackagesItemView(packagesDetails: internetPackages[index],),
            onTap: () {
              widget.didClickedOnPackages(internetPackages[index]);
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
        internetPackages = widget.internetPackages;
      } else {
        internetPackages = widget.internetPackages
            .where((e) =>
            (e.description ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
}

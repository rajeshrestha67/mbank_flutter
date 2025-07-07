import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/Internet/GenericInternet/GenericInternetDetailsView/GenericInternetPackgesItemView.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackages.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class GenericInternetPackgesView extends StatefulWidget {
  final List<InternetGenericPackages> internetGenericPackages;
  final Function(InternetGenericPackages) didClickedOnPackages;
  const GenericInternetPackgesView({super.key, required this.internetGenericPackages, required this.didClickedOnPackages});

  @override
  State<GenericInternetPackgesView> createState() => _GenericInternetPackgesViewState();
}

class _GenericInternetPackgesViewState extends State<GenericInternetPackgesView> {
  final TextEditingController searchTextController = TextEditingController();
  List<InternetGenericPackages> internetGenericPackages = [];

  @override
  void initState() {
    super.initState();
    internetGenericPackages = widget.internetGenericPackages;
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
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
                        packageList(),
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
            filterPackageList(value);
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

  Widget packageList() {
    return (internetGenericPackages.isNotEmpty)
        ? Expanded(
      child: ListView.builder(
        itemCount: internetGenericPackages.length,
        itemBuilder: (context, index) {
          return InkWell(
            child: GenericInternetPackgesItemView(packagesDetails: internetGenericPackages[index],),
            onTap: () {
              widget.didClickedOnPackages(internetGenericPackages[index]);
              Navigator.pop(context);
            },
          );
        },
      ),
    )
        : const NoDataFoundView();
  }

  void filterPackageList(String query) {
    setState(() {
      if (query.isEmpty) {
        internetGenericPackages = widget.internetGenericPackages;
      } else {
        internetGenericPackages = widget.internetGenericPackages
            .where((e) =>
            (e.label ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceGenericDetailsView/GenericRemittanceSearchListView/GenericRemittanceSearchItemView.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';


class GenericRemittanceSearchListView extends StatefulWidget {
  final String titleName;
  final List<String> detailsList;
  final Function(String) stringDetailResultOnTap;
  const GenericRemittanceSearchListView({super.key, required this.detailsList, required this.stringDetailResultOnTap, required
  this.titleName});

  @override
  State<GenericRemittanceSearchListView> createState() => _GenericRemittanceSearchListViewState();
}

class _GenericRemittanceSearchListViewState extends State<GenericRemittanceSearchListView> {
  final TextEditingController searchTextController = TextEditingController();
  List<String> listDetails = [];

  @override
  void initState() {
    super.initState();
    listDetails = widget.detailsList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: widget.titleName ?? ""),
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
    return (listDetails.isNotEmpty)
        ? Expanded(
      child: ListView.builder(
        itemCount: listDetails.length,
        itemBuilder: (context, index) {
          return InkWell(
            child: GenericRemittanceSearchItemView(name: listDetails[index],),
            onTap: () {
              widget.stringDetailResultOnTap(listDetails[index]);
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
        listDetails = widget.detailsList;
      } else {
        listDetails = widget.detailsList
            .where((location) =>
            (location ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }
}

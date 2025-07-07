import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/dashboard/quickPayment/viewAllQuickPayment/ViewAllQuickPaymentItemsView.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class ViewAllQuickPayment extends StatefulWidget {
  final List<CategoryDetails> categoryDetails;
  const ViewAllQuickPayment({super.key, required this.categoryDetails});

  @override
  State<ViewAllQuickPayment> createState() => _ViewAllQuickPaymentState();
}

class _ViewAllQuickPaymentState extends State<ViewAllQuickPayment> {
  final TextEditingController searchTextController = TextEditingController();
  List<CategoryDetails> categoryDetails = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    categoryDetails = widget.categoryDetails;
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      backgroundColor: context.backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: "Payments"),
            Padding(
              padding: const EdgeInsets.only(top: curvedToolbarBottomMargin),
              child: Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Card(
                  color: context.surfaceColor,
                  child: Padding(
                    padding: const EdgeInsets.all(halfPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        searchWidget(),
                        const SizedBox(height: halfPadding,),
                        categoryList(),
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
  Widget categoryList() {
    return (categoryDetails.isNotEmpty)
        ? Expanded(
      child: ListView.builder(
        itemCount: categoryDetails.length,
        itemBuilder: (context, index) {
          return ViewAllQuickPaymentItemsView(categoryDetails: categoryDetails[index],);
        },
      ),
    )
        : const NoDataFoundView();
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
  void filterLocationList(String query) {
    setState(() {
      if (query.isEmpty) {
        categoryDetails = widget.categoryDetails;
      } else {
        categoryDetails = widget.categoryDetails
            .where((e) => (e.services?.any((s) =>
            (s.service ?? "").toLowerCase().contains(query.toLowerCase()))) ?? false)
            .toList();
      }
    });
  }
}
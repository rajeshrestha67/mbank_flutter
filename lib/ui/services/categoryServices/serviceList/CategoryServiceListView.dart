import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/widget/ServiceItemView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/custom/searchView/SearchView.dart';
import '../CategoryServiceView.dart';

class CategoryServiceListView extends StatefulWidget {
  final List<Services> serviceList;
  final String title;
  final String serviceCatUid;

  const CategoryServiceListView({Key? key, required this.title, required this.serviceList, required this.serviceCatUid}) : super(key: key);

  @override
  State<CategoryServiceListView> createState() => _CategoryServiceListViewState();
}

class _CategoryServiceListViewState extends State<CategoryServiceListView> {
  late AppLocalizations localizations;
  TextEditingController searchController = TextEditingController();
  final searchKey = GlobalKey<FormFieldState>();

  late List<Services> _filteredServiceList;

  @override
  void initState() {
    super.initState();
    _filteredServiceList = widget.serviceList;
  }

  @override
  Widget build(BuildContext context) {
    localizations = context.localizations;
    return ScaffoldWrapper(
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(titleName: widget.title),
            Padding(
              padding: const EdgeInsets.only(left: halfPadding, right: halfPadding, top: curvedToolbarBottomMargin),
              child: Card(
                child: Column(
                  children: [
                    const SizedBox(height: margin),
                    searchView(),
                    const SizedBox(height: halfMargin),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(extraSmallPadding),
                        child: Card(
                          color: Palette.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardRadius)),
                          child: loadServiceList(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget searchView() {
    return Padding(
      padding: const EdgeInsets.only(left: halfPadding, right: halfPadding),
      child: SearchView(
        label: localizations.search,
        keyboardType: TextInputType.text,
        controller: searchController,
        maxLines: 1,
        formFieldKey: searchKey,
        onChanged: (value) {
          filterCategoryServices(value);
        },
      ),
    );
  }

  void filterCategoryServices(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredServiceList = widget.serviceList;
      } else {
        _filteredServiceList = widget.serviceList.where((service) => (service.service ?? "").toLowerCase().contains(query.toLowerCase())).toList();
      }
    });
  }

  Widget loadServiceList(BuildContext context) {
    return GridView.count(
        crossAxisCount: 3,
        children: List.generate(_filteredServiceList.length, (index) {
          Services service = _filteredServiceList[index];
          return GestureDetector(
            child: ServiceItemView(service: service),
            onTap: () {
              navigateToPage(context,CategoryServiceView(services: service, serviceCatUid: widget.serviceCatUid,));
            },
          );
        }));
  }
}
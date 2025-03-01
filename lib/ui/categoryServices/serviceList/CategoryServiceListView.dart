import 'package:flutter/material.dart';
import '../../../configs/Dimens.dart';import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/ui/categoryServices/widget/ServiceItemView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../configs/Palette.dart';
import '../../../network/apiResponse/CategoryResponse.dart';
import '../CategoryServiceView.dart';

class CategoryServiceListView extends StatelessWidget {
  final List<Services> serviceList;
  final String title;

  const CategoryServiceListView(
      {Key? key, required this.title, required this.serviceList})
      : super(key: key);

  //final searchFilterController = TextEditingController(text: "9861446290");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [
              AppToolbarView(titleName: title),
              const SizedBox(height: margin),
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12),
                child: searchServiceField(context),
              ),
              const SizedBox(height: halfMargin),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(cardRadius)),
                    child: loadServiceList(context),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget loadServiceList(BuildContext context) {
    return GridView.count(
        crossAxisCount: 3,
        children: List.generate(serviceList.length, (index) {
          Services service = serviceList[index];
          return GestureDetector(
            child: ServiceItemView(service: service),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => CategoryServiceView(services: service),
                ),
              );
            },
          );
        }));
  }

  Widget searchServiceField(BuildContext context) {
    return TextField(
        //controller: searchFieldController,
        decoration: InputDecoration(
      filled: true,
      fillColor: Palette.editTextBgColor,
      prefixIcon: const Icon(Icons.search),
      hintText: AppLocalizations.of(context)!.searchForServicesOrCategory,
      hintStyle: const TextStyle(
        color: Palette.hintTextColor,
        fontFamily: Strings.fontFamily,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide:
            const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
        borderRadius: BorderRadius.circular(30),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide:
            const BorderSide(color: Palette.editTextStrokeColor, width: 0.6),
        borderRadius: BorderRadius.circular(30.0),
      ),
      contentPadding: const EdgeInsets.all(0.0),
    ));
  }
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/ui/categoryServices/widget/ServiceItemView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import '../../../configs/Palette.dart';
import '../../../network/apiResponse/CategoryResponse.dart';

class CategoryServiceListView extends StatelessWidget {
  final List<Services> serviceList;
  final String title;

  const CategoryServiceListView(
      {Key? key, required this.title, required this.serviceList})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          color: Palette.getBackgroundColorWithOpacity(),
          child: Column(
            children: [
              AppToolbarView(titleName: title),
              loadServiceList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget loadServiceList() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.padding),
        child: GridView.count(
            crossAxisCount: 3,
            padding: EdgeInsets.all(8),
            children: List.generate(serviceList.length, (index) {
              Services service = serviceList[index];
              return ServiceItemView(service: service);
            })),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/CategoryItemView.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/CategoryServiceView.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/serviceList/CategoryServiceListView.dart';
import 'package:mbank_app_flutter/ui/services/topUp/MobileTopUpView.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';

class CategoryLoader {
  final BuildContext context;
  final CustomerDetails customerDetails;

  CategoryLoader({required this.context, required this.customerDetails});

  Widget loadCategories(List<CategoryDetails> categoryDetailsList) {
    return Padding(
      padding: const EdgeInsets.only(
        top: padding,
        left: halfPadding,
        right: halfPadding,
      ),
      child: GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        physics: const PageScrollPhysics(),
        children: List.generate(categoryDetailsList.length, (index) {
        // children: List.generate(7, (index) {
          CategoryDetails categoryDetails = categoryDetailsList[index];
          return GestureDetector(
            child: CategoryItemView(categoryDetails: categoryDetails),
            onTap: () {
              switch (categoryDetails.name!.toLowerCase()) {
                case "category":
                case "mobile top-up":
                case "mobile -top up":
                case "top up":
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return MobileTopUpView(
                      categoryDetails: categoryDetails,
                      // customerDetails: customerDetails,
                    );
                  }));
                  break;
                default:
                  if (categoryDetails.services != null &&
                      categoryDetails.services!.length > 1) {
                    List<Services> serviceList = categoryDetails.services!;
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                          return CategoryServiceListView(
                              title: categoryDetails.name ?? '',
                              serviceList: serviceList,
                            serviceCatUid: categoryDetails.uniqueIdentifier ?? "",);
                        }));
                  } else {
                    if (categoryDetails.services != null &&
                        categoryDetails.services!.isNotEmpty) {
                      Services services = categoryDetails.services![0];
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return CategoryServiceView(services: services,serviceCatUid: categoryDetails.uniqueIdentifier ?? "",);
                        },
                      ));
                    }
                  }
                  break;
              }
            },
          );
        }),
      ),
    );
  }
}

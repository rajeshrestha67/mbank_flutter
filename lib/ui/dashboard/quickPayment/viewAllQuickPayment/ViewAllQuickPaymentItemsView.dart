import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/dashboard/quickPayment/viewAllQuickPayment/ViewAllCategoryServices.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceServiceProviderView/RemittanceDetailsReceiveView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/AirlinesView.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/CategoryServiceView.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/serviceList/CategoryServiceListView.dart';
import 'package:mbank_app_flutter/ui/services/nea/ui/NeaView.dart';
import 'package:mbank_app_flutter/ui/services/topUp/MobileTopUpView.dart';
import 'package:mbank_app_flutter/ui/widgets/reusableWidget/NoDataFoundView.dart';

class ViewAllQuickPaymentItemsView extends StatefulWidget {
  final CategoryDetails categoryDetails;

  const ViewAllQuickPaymentItemsView({super.key, required this.categoryDetails});

  @override
  State<ViewAllQuickPaymentItemsView> createState() => _ViewAllQuickPaymentItemsViewState();
}

class _ViewAllQuickPaymentItemsViewState extends State<ViewAllQuickPaymentItemsView> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(halfPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.categoryDetails.name ?? "",style: semiMediumTextStyle(Palette.textColor, false),),
            const SizedBox(height: halfPadding,),
            Container(
              color: Colors.grey,
              height: 1,
            ),
            const SizedBox(height: halfPadding,),
            loadServices(),
          ],
        ),
      ),
    );
  }
  Widget loadServices() {
    return SizedBox(
      height: 100,
      child: (widget.categoryDetails.services?.isNotEmpty ?? false) ? ListView.builder(
        itemCount: widget.categoryDetails.services?.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            child: ViewAllCategoryServices(service: widget.categoryDetails.services![index],),
            onTap: () {
              switch (widget.categoryDetails.uniqueIdentifier!.toLowerCase()) {
                case "category":
                case "mobile top-up":
                case "mobile -top up":
                case "topup":
                  navigateToPage(
                      context,
                      MobileTopUpView(categoryDetails: widget.categoryDetails /*,
                      customerDetails: customerDetails,*/
                      ));
                  break;

                case "electricity":
                  navigateToPage(
                      context,
                      NeaView(categoryDetails: widget.categoryDetails /*,
                      customerDetails: customerDetails,*/
                      ));
                  break;

                case "airlines":
                  navigateToPage(context, AirlinesView(categoryDetails: widget.categoryDetails));
                  break;
                case "remittance":
                  navigateToPage(context, RemittanceServiceProviderView());
                  break;

                default:
                      Navigator.push(context, MaterialPageRoute(builder: (context) {
                        return CategoryServiceView(
                          services:  widget.categoryDetails.services![index],
                          serviceCatUid: widget.categoryDetails.uniqueIdentifier ?? "",
                        );
                      }));
                  break;
              }
            },
          );
        },
      ) : const NoDataFoundView(),
    );
  }
}

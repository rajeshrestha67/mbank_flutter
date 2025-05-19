import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceServiceProviderView/RemittanceDetailsReceiveView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/AirlinesView.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/CategoryServiceView.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/serviceList/CategoryServiceListView.dart';
import 'package:mbank_app_flutter/ui/services/nea/ui/NeaView.dart';
import 'package:mbank_app_flutter/ui/services/topUp/MobileTopUpView.dart';

import '../../../configs/Dimens.dart';
import '../../../network/apiResponse/CategoryResponse.dart';
import '../../../network/base/ApiResponseState.dart';
import '../home/bloc/HomeBloc.dart';
import '../home/widget/CategoryItemView.dart';

class QuickPayment extends StatefulWidget {
  const QuickPayment({Key? key}) : super(key: key);

  @override
  State<QuickPayment> createState() => _QuickPaymentState();
}

class _QuickPaymentState extends State<QuickPayment> {
  @override
  Widget build(BuildContext context) {
    return quickPaymentView(context);
  }

  Widget quickPaymentView(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge!.color;
    return Container(
      color: Theme.of(context).colorScheme.onBackground,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: padding, right: padding, top: 24),
            child: Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.quickPayments,
                  // style: mediumHeadingStyle(Palette.textColor),
                  style: mediumHeadingStyle(textColor!),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {},
                  child: Text(AppLocalizations.of(context)!.viewAll),
                ),
              ],
            ),
          ),
          BlocBuilder<CategoryBloc, ApiResponseState>(
            builder: (context, state) {
              if (state.status == Status.completed) {
                return loadCategories(state.data);
              } else {
                return Container();
              }
            },
          ),
        ],
      ),
    );
  }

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
          CategoryDetails categoryDetails = categoryDetailsList[index];
          return GestureDetector(
            child: CategoryItemView(categoryDetails: categoryDetails),
            onTap: () {
              switch (categoryDetails.uniqueIdentifier!.toLowerCase()) {
                case "category":
                case "mobile top-up":
                case "mobile -top up":
                case "topup":
                navigateToPage(context, MobileTopUpView(categoryDetails: categoryDetails /*,
                      customerDetails: customerDetails,*/
                ));
                  break;

                case "electricity":
                  navigateToPage(context, NeaView(categoryDetails: categoryDetails /*,
                      customerDetails: customerDetails,*/));
                  break;

                case "airlines":
                  navigateToPage(context, AirlinesView(categoryDetails: categoryDetails));
                  break;
                case "remittance":
                  navigateToPage(context, RemittanceServiceProviderView());
                  break;

                default:
                  if (categoryDetails.services != null && categoryDetails.services!.length > 1) {
                    List<Services> serviceList = categoryDetails.services!;
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return CategoryServiceListView(title: categoryDetails.name ?? '', serviceList: serviceList,
                        serviceCatUid: categoryDetails.uniqueIdentifier ?? "",);
                    }));
                  } else {
                    if (categoryDetails.services != null && categoryDetails.services!.isNotEmpty) {
                      Services services = categoryDetails.services![0];
                      Navigator.push(context, MaterialPageRoute(builder: (context) {
                        return CategoryServiceView(services: services, serviceCatUid: categoryDetails.uniqueIdentifier ?? "",);
                      }));
                    }
                  }

                  break;
              }
            },
          );
        }),
      ),
      /*),*/
    );
  }
}

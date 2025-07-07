import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeEvent.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeState.dart';
import 'package:mbank_app_flutter/ui/dashboard/quickPayment/viewAllQuickPayment/ViewAllQuickPayment.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceServiceProviderView/RemittanceDetailsReceiveView.dart';
import 'package:mbank_app_flutter/ui/services/airlines/AirlinesView.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/CategoryServiceView.dart';
import 'package:mbank_app_flutter/ui/services/categoryServices/serviceList/CategoryServiceListView.dart';
import 'package:mbank_app_flutter/ui/services/nea/ui/NeaView.dart';
import 'package:mbank_app_flutter/ui/services/topUp/MobileTopUpView.dart';

import '../../../configs/Dimens.dart';
import '../../../network/apiResponse/CategoryResponse.dart';
import '../home/bloc/HomeBloc.dart';
import '../home/widget/CategoryItemView.dart';

class QuickPayment extends StatefulWidget {
  const QuickPayment({Key? key}) : super(key: key);

  @override
  State<QuickPayment> createState() => _QuickPaymentState();
}

class _QuickPaymentState extends State<QuickPayment> {

  List<CategoryDetails>? categoryLists;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<HomeBloc>().add(FetchCategoryWiseService());
  }

  @override
  Widget build(BuildContext context) {
    return quickPaymentView(context);
  }

  Widget quickPaymentView(BuildContext context) {
    return Container(
      color: context.onPrimaryColor,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: padding, right: padding, top: 24),
            child: Row(
              children: [
                Text(
                  context.localizations.quickPayments,
                  // style: mediumHeadingStyle(Palette.textColor),
                  style: mediumHeadingStyle(context.regularTextColor),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    navigateToPage(context, ViewAllQuickPayment(categoryDetails: categoryLists ?? [],));
                  },
                  child: Text(context.localizations.viewAll),
                ),
              ],
            ),
          ),
          BlocBuilder<HomeBloc, GlobalApiResponseState>(
            builder: (context, state) {
              if (state.status == GlobalApiStatus.completed) {
                if (state is CategorySuccessState) {
                  categoryLists = state.data;
                  return loadCategories(state.data);
                } else {
                  return const SizedBox.shrink();
                }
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
                  navigateToPage(
                      context,
                      MobileTopUpView(categoryDetails: categoryDetails /*,
                      customerDetails: customerDetails,*/
                          ));
                  break;

                case "electricity":
                  navigateToPage(
                      context,
                      NeaView(categoryDetails: categoryDetails /*,
                      customerDetails: customerDetails,*/
                          ));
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
                      return CategoryServiceListView(
                        title: categoryDetails.name ?? '',
                        serviceList: serviceList,
                        serviceCatUid: categoryDetails.uniqueIdentifier ?? "",
                      );
                    }));
                  } else {
                    if (categoryDetails.services != null && categoryDetails.services!.isNotEmpty) {
                      Services services = categoryDetails.services![0];
                      Navigator.push(context, MaterialPageRoute(builder: (context) {
                        return CategoryServiceView(
                          services: services,
                          serviceCatUid: categoryDetails.uniqueIdentifier ?? "",
                        );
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

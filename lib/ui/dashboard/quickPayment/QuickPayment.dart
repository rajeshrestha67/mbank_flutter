import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../configs/Dimens.dart';
import '../../../network/apiResponse/CategoryResponse.dart';
import '../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../network/base/ApiResponseState.dart';
import '../../../network/repository/HomeRepository.dart';
import '../../categoryServices/CategoryServiceView.dart';
import '../../categoryServices/serviceList/CategoryServiceListView.dart';
import '../../custom/appToolbar/AppToolbar.dart';
import '../../decoration/Styles.dart';
import '../../decoration/TextStyleManager.dart';
import '../../topUp/MobileTopUpView.dart';
import '../home/bloc/HomeBloc.dart';
import '../home/bloc/HomeEvent.dart';
import '../home/widget/CategoryItemView.dart';
import '../home/widget/load_categories.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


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
            padding:
                const EdgeInsets.only(left: padding, right: padding, top: 24),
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
        children: List.generate(8, (index) {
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
                      categoryDetails: categoryDetails/*,
                      customerDetails: customerDetails,*/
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
                          serviceList: serviceList);
                    }));
                  } else {
                    if (categoryDetails.services != null &&
                        categoryDetails.services!.isNotEmpty) {
                      Services services = categoryDetails.services![0];
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return CategoryServiceView(services: services);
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

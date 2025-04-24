import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponseTransactionList.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/dashboard/recent/RecentView.dart';

class RecentItemView extends StatelessWidget {
  final TransactionHistoryResponseTransactionList transactionDetails;
  const RecentItemView({super.key, required this.transactionDetails});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Palette.white,
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(extraSmallPadding),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(clipBehavior: Clip.none, children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Palette.primaryColor
                      .withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Image.asset(
                    'assets/images/profile_img.jpeg',
                    height: 20,
                    width: 20,
                  ),
                ),
              ),
              Positioned(
                left: 35,
                top: 35,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    borderRadius:
                    const BorderRadius.all(
                        Radius.circular(8)),
                    color: transactionDetails.status?.toUpperCase() == "complete".toUpperCase()
                        ? Palette.success
                        : Palette.failed,
                  ),
                  child: Center(
                    child: Icon(
                      transactionDetails.status?.toUpperCase() == "complete".toUpperCase()
                          ? Icons.check
                          : Icons.close,
                      color: Palette.white,
                      size: 10,
                    ),
                  ),
                ),
              ),
            ]),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(transactionDetails.service ?? "",
                    style: regularTextStyle(Palette.textColor, true),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(transactionDetails.serviceTo ?? "",
                    maxLines: 3,
                    style: smallTextStyle(Palette.textColor),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(transactionDetails.date ?? "",
                    style: smallTextStyle(Palette.textColor),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                ],
              ),
            ),
            Flexible(
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding:
                  const EdgeInsets.only(right: 8.0),
                  child: Column(
                    children: [
                      Text("${context.localizations.npr} ${transactionDetails.amount.toString()}",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            color: transactionDetails.status?.toUpperCase() == "complete".toUpperCase()
                                ? Palette.success
                                : Palette.failed,
                            fontSize: 14,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.normal),
                      ),
                      SizedBox(height: halfPadding,),
                      Text(transactionDetails.status ?? "",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            color: transactionDetails.status?.toUpperCase() == "complete".toUpperCase()
                                ? Palette.success
                                : Palette.failed,
                            fontSize: 12,
                            fontFamily: Strings.fontFamily,
                            fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

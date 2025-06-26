
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponseDetail.dart';

class AccountLimitViewDialog extends StatefulWidget {
  final LimitResponseDetail limitResponseDetail;

  const AccountLimitViewDialog({Key? key, required this.limitResponseDetail})
      : super(key: key);

  @override
  State<AccountLimitViewDialog> createState() => _AccountLimitViewDialogState();
}

class _AccountLimitViewDialogState extends State<AccountLimitViewDialog> {
  late LimitResponseDetail limitResponseDetail;
  late double amountLimit;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    limitResponseDetail = widget.limitResponseDetail;
    amountLimit = limitResponseDetail.usedDailyAmount! /
        limitResponseDetail.dailyAmountLimit!;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(halfMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              height: 10,
            ),
            Center(
              child: Text(
                Strings.transactionLimit,
                style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: mediumTextSize,
                    fontWeight: FontWeight.normal),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Divider(
              height: 10,
              color: Palette.green,
              thickness: 1,
              indent: 10,
              //Spacing at the top of divider.
              endIndent: 10, //
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(halfMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Max amount per transaction
                  maxLimitPerTransaction(),

                  const SizedBox(
                    height: 10,
                  ),
                  countTransaction(),

                  const SizedBox(
                    height: 10,
                  ),
                  dailyAmountTransaction(),
                  const SizedBox(
                    height: 10,
                  ),

                  monthlyTransaction(),
                  const SizedBox(
                    height: 10,
                  ),
                  buttonView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget maxLimitPerTransaction() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            Strings.maxAmountPerTransaction,
            style: const TextStyle(
                fontFamily: Strings.fontFamily,
                fontSize: regularTextSize,
                fontWeight: FontWeight.normal),
          ),
          Text(
            Strings.rs + limitResponseDetail.perTransactionLimit.toString(),
            style: const TextStyle(
                fontFamily: Strings.fontFamily,
                fontSize: mediumTextSize,
                fontWeight: FontWeight.normal),
          ),
        ],
      ),
    );
  }

  Widget countTransaction() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(
          color: Palette.black,
          width: 0.1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.transactionCountForToday,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
            const SizedBox(
              height: 5,
            ),
            LinearProgressIndicator(
              value: limitResponseDetail.usedDailyCount! /
                  limitResponseDetail.dailyCountLimit!,
              backgroundColor: Palette.grey,
              valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
            ),
            Text(
              limitResponseDetail.usedDailyCount!.toString() +
                  Strings.outOf +
                  limitResponseDetail.dailyCountLimit!.toString() +
                  Strings.transactions,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: mediumTextSize,
                  fontWeight: FontWeight.normal),
            ),
            Text(
              Strings.remainingCountLimit +
                  limitResponseDetail.remainingDailyCount!.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }

  Widget dailyAmountTransaction() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(
          color: Palette.black,
          width: 0.1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.transactionAmountForToday,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
            const SizedBox(
              height: 5,
            ),
            Center(
              child: LinearProgressIndicator(
                value: limitResponseDetail.usedDailyAmount! /
                    limitResponseDetail.dailyAmountLimit!,
                backgroundColor: Palette.grey,
                valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
              ),
            ),
            Text(
              limitResponseDetail.usedDailyAmount.toString() +
                  Strings.outOf +
                  limitResponseDetail.dailyAmountLimit.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: mediumTextSize,
                  fontWeight: FontWeight.normal),
            ),
            Text(
              Strings.remainingDailyAmountLimit +
                  limitResponseDetail.remainingDailyAmount.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }

  Widget monthlyTransaction() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border.all(
          color: Palette.black,
          width: 0.1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.transactionAmountForThisMonth,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
            const SizedBox(
              height: 5,
            ),
            Center(
              child: LinearProgressIndicator(
                value: limitResponseDetail.usedMonthlyAmount! /
                    limitResponseDetail.monthlyAmountLimit!,
                backgroundColor: Palette.grey,
                valueColor: AlwaysStoppedAnimation<Color>(Palette.primaryColor),
              ),
            ),
            Text(
              limitResponseDetail.usedMonthlyAmount.toString() +
                  Strings.outOf +
                  limitResponseDetail.monthlyAmountLimit.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: mediumTextSize,
                  fontWeight: FontWeight.normal),
            ),
            Text(
              Strings.remainingMonthlyAmountLimit +
                  limitResponseDetail.remainingMonthlyAmount.toString(),
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: regularTextSize,
                  fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }

  Widget buttonView() {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
      },
      child: Center(
          child: Container(
        height: 30,
        width: 60,
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(8)),
            border: Border.all(width: 0.1, color: Palette.black)),
        child: Center(
            child: Text(
          Strings.done,
          style: TextStyle(
              fontFamily: Strings.fontFamily,
              fontSize: regularTextSize,
              fontWeight: FontWeight.normal,
              color: Palette.primaryColor),
        )),
      )),
    );
  }
}

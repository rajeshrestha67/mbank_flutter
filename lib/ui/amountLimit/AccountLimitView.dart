import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponseDetail.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';

class AccountLimitView extends StatefulWidget {
  final LimitResponseDetail limitResponseDetail;

  const AccountLimitView({Key? key, required this.limitResponseDetail})
      : super(key: key);

  @override
  State<AccountLimitView> createState() => _AccountLimitViewState();
}

class _AccountLimitViewState extends State<AccountLimitView> {
  late LimitResponseDetail limitResponseDetail;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    limitResponseDetail = widget.limitResponseDetail;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        child: Padding(
          padding: const EdgeInsets.all(halfMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                    Text(
                      Strings.maxAmountPerTransaction,
                      style: const TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                    //RS max amount
                    Text(
                      Strings.rs + limitResponseDetail.perTransactionLimit.toString(),
                      style: const TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: mediumTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(
                      height: 10,
                    ),

                    //Transaction count for today
                    Text(
                      Strings.transactionCountForToday ,
                      style: const TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    LinearPercentIndicator(
                      percent: limitResponseDetail.usedDailyCount!.toDouble(),
                      progressColor: Palette.primaryColor,
                    ),

                    //used count out of 10
                    const Text(
                      '0 out of 10 Trasanctions ' ,
                      style: TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: mediumTextSize,
                          fontWeight: FontWeight.normal),
                    ),

                    // remaining count from limit
                    const Text(
                      'Remaining Count Limit 10 ',
                      style: TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),

                     const SizedBox(
                       height: 10,
                     ),
                     //transaction amount for today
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
                      child: LinearPercentIndicator(

                      ),
                    ),

                    //used amount out of max amount
                    const Text(
                      '0 out of 10 Trasanctions ' ,
                      style: TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: mediumTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                     // remaining daily amount from limit
                     Text(
                      Strings.remainingDailyAmountLimit,
                      style: const TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),

                    const SizedBox(
                      height: 10,
                    ),



                    Text(
                      Strings.transactionAmountForThisMonth ,
                      style: const TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                    const SizedBox(
                      height: 5,
                    ),

                    LinearPercentIndicator(

                    ),

                    const Text(
                      '0 out of 10 Trasanctions ' ,
                      style: TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                    Text(
                      Strings.remainingMonthlyAmountLimit,
                      style: const TextStyle(
                          fontFamily: Strings.fontFamily,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.normal),
                    ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

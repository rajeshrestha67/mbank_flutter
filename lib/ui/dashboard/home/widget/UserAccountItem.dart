import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Strings.dart';
import '../../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';

class UserAccountItem extends StatelessWidget {
  final AccountDetail accountDetail;

  const UserAccountItem({Key? key, required this.accountDetail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Palette.white,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              accountDetail.accountType ?? '',
              style: regularTextStyleColorblack(),
            ),
            Text(
              accountDetail.accountNumber ?? '',
              style: regularTextStyleColorblack(),
            ),
            const SizedBox(height: halfMargin),
            Row(
              children: [
                Text(
                  Strings.currency + (accountDetail.availableBalance ?? ""),
                  style: const TextStyle(
                      color: Palette.textColor,
                      fontSize: largeTextSize,
                      fontWeight: FontWeight.w900,
                      fontFamily: Strings.fontFamily),
                ),
                /*Image.asset(
                  "assets/icon/ic_eye_on.png",
                  height: 30,
                  width: 30,
                )*/
                const Spacer(),
                Column(
                  children: [
                    const Text(
                      Strings.interest,
                      style: TextStyle(
                          color: Palette.textColor,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.w600,
                          fontFamily: Strings.fontFamily),
                    ),
                    Text(
                      Strings.currency + (accountDetail.accruedInterest ?? ""),
                      style: const TextStyle(
                          color: Palette.textColor,
                          fontSize: regularTextSize,
                          fontWeight: FontWeight.w600,
                          fontFamily: Strings.fontFamily),
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

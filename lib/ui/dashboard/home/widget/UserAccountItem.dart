import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../../../configs/Strings.dart';
import '../../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';

class UserAccountItem extends StatelessWidget {
  final AccountDetail accountDetail;

  const UserAccountItem({Key? key, required this.accountDetail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              accountDetail.accountType ?? '',
              style: TextStyleManager.getRegularTextStyleColorWhite(),
            ),
            Text(
              accountDetail.accountNumber ?? '',
              style: TextStyleManager.getRegularTextStyleColorWhite(),
            ),
            const SizedBox(height: Dimens.halfMargin),
            Row(
              children: [
                Text(
                  Strings.currency + (accountDetail.availableBalance ?? ""),
                  style: const TextStyle(
                      color: Palette.white,
                      fontSize: Dimens.largeTextSize,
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
                          color: Palette.white,
                          fontSize: Dimens.regularTextSize,
                          fontWeight: FontWeight.w600,
                          fontFamily: Strings.fontFamily),
                    ),
                    Text(
                      Strings.currency + (accountDetail.accruedInterest ?? ""),
                      style: const TextStyle(
                          color: Palette.white,
                          fontSize: Dimens.regularTextSize,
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

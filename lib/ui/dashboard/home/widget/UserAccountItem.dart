import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Strings.dart';
import '../../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class UserAccountItem extends StatelessWidget {
  final AccountDetail accountDetail;

  const UserAccountItem({Key? key, required this.accountDetail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      margin: const EdgeInsets.all(0),
      padding: const EdgeInsets.all(0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              accountDetail.accountType ?? '',
              style: regularTextStyle(Palette.white, false),
            ),
            Text(
              accountDetail.accountNumber ?? '',
              style: regularTextStyle(Palette.white ,false),
            ),
            const SizedBox(height: halfMargin),
            Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.currency + (accountDetail.availableBalance ?? ""),
                  style: mediumTextStyle(Palette.white),
                ),
                const SizedBox(width: 5),
                Image.asset(
                  "assets/icons/ic_eye_on.png",
                  height: 30,
                  width: 30,
                  color: Palette.white,
                ),
                const Spacer(),
                Column(
                  children: [
                    Text(
                      AppLocalizations.of(context)!.interest,
                      style: regularTextStyle(Palette.white,false),
                    ),
                    Text(
                      AppLocalizations.of(context)!.currency + (accountDetail.accruedInterest ?? ""),
                      style: regularTextStyle(Palette.white,false),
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

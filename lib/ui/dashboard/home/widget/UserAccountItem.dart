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
    final textColor = Theme.of(context).textTheme.bodyText1!.color;
    return Card(
      // color: Palette.white,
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
              style: regularTextStyle(textColor!,false),
            ),
            Text(
              accountDetail.accountNumber ?? '',
              style: regularTextStyle(textColor!,false),
            ),
            const SizedBox(height: halfMargin),
            Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.currency + (accountDetail.availableBalance ?? ""),
                  style: mediumTextStyle(Palette.orange),
                ),
                const SizedBox(width: 5),
                Image.asset(
                  "assets/icons/ic_eye_on.png",
                  height: 30,
                  width: 30,
                  color: Palette.iconColor,
                  // color: Theme.of(context).colorScheme.onBackground,
                ),
                const Spacer(),
                Column(
                  children: [
                    Text(
                      AppLocalizations.of(context)!.interest,
                      style: regularTextStyle(textColor,false),
                    ),
                    Text(
                      AppLocalizations.of(context)!.currency + (accountDetail.accruedInterest ?? ""),
                      style: regularTextStyle(textColor,false),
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

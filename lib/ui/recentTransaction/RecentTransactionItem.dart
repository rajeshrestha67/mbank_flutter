import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/l10n/app_localizations.dart';

class RecentTransactionItem extends StatelessWidget {
  final RecentTransactionDetails item;

  const RecentTransactionItem({Key? key, required this.item}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.all(halfPadding),
        child: Row(
          children: [
            ImageManager().loadNetworkImage(
              item.iconUrl ?? "",
              35,
              35,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: halfPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      (item.destination ?? "") + " " + (item.service ?? ""),
                      style: regularTextStyle(Palette.textColor, true),
                    ),
                    Text(
                        "${AppLocalizations.of(context)!.amount}: ${item.amount} ",
                        style: smallTextStyle(
                          Palette.textColor,
                        )),
                    Text(
                      "${item.date}",
                      style: smallTextStyle(
                        Palette.textColor,
                      ),
                    )
                  ],
                ),
              ),
            ),
            showStatus(item)
          ],
        ),
      ),
    );
  }

  Widget showStatus(RecentTransactionDetails item) {
    if (item.status case var status) {
      if (status == "complete") {
        return Text(
          "$status",
          style: smallTextStyle(Palette.green),
        );
      } else {
        return Text(
          "$status",
          style: smallTextStyle(Palette.red),
        );
      }
    }
  }
}

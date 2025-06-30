import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';

class RevenuePaymentItemViews extends StatelessWidget {
  final String title;
  final String detail;
  const RevenuePaymentItemViews({super.key, required this.title, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: extraSmallMargin),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style:  regularTextStyle(context.regularTextColor, false),
            ),
          ),
          SizedBox(width: extraSmallMargin),
          Expanded(
            flex: 3,
            child: Text(
              detail,
              textAlign: TextAlign.right,
              style: ltMediumTextStyle(context.regularTextColor),
            ),
          ),
        ],
      ),
    );
  }
}

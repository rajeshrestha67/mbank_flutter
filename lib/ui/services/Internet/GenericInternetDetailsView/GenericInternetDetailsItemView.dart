import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackages.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackagesDetailsResponse.dart';

class GenericInternetDetailsItemView extends StatelessWidget {
  final InternetGenericPackagesDetailsResponse? internetGenericKeyValue;
  const GenericInternetDetailsItemView({super.key, required this.internetGenericKeyValue});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: extraSmallMargin),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              internetGenericKeyValue?.label ?? "",
              style:  regularTextStyle(context.regularTextColor, false),
            ),
          ),
          const SizedBox(width: extraSmallMargin),
          Expanded(
            flex: 3,
            child: Text(
              internetGenericKeyValue?.value ?? "",
              textAlign: TextAlign.right,
              style: ltMediumTextStyle(context.regularTextColor),
            ),
          ),
        ],
      ),
    );
  }
}

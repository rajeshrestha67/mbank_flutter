import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/model/InsuranceGeneric/InsuranceGenericDetailParams.dart';

class InsuranceGenericDetailItemView extends StatelessWidget {
  final InsuranceGenericDetailParams? insuranceGenericKeyValue;
  const InsuranceGenericDetailItemView({super.key, required this.insuranceGenericKeyValue});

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
              insuranceGenericKeyValue?.label ?? "",
              style:  regularTextStyle(context.regularTextColor, false),
            ),
          ),
          const SizedBox(width: extraSmallMargin),
          Expanded(
            flex: 3,
            child: Text(
              insuranceGenericKeyValue?.value ?? "",
              textAlign: TextAlign.right,
              style: ltMediumTextStyle(context.regularTextColor),
            ),
          ),
        ],
      ),
    );
  }
}

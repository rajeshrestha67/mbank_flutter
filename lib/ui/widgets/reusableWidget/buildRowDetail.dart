import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

import '../../../configs/Dimens.dart';
import '../../../support/utils/managers/ImageManager.dart';

class BuildRowDetail extends StatelessWidget {
  final String label1;
  final String value1;
  final String? label2;
  final String? value2;
  final String? iconUrl;

  const BuildRowDetail(
      {super.key,
      this.iconUrl,
      required this.label1,
      required this.value1,
      this.label2, this.value2});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: extraSmallPadding),
      child: Row(
        children: [
          iconUrl != null
              ? ImageManager().loadNetworkImage(iconUrl!, 30.0, 30.0)
              : const SizedBox.shrink(),
          const SizedBox(
            width: 10.0,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label1, style: regularTextStyle(Theme.of(context).textTheme.bodyMedium!.color!, true),),
              Text(value1),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              label2 != null? Text(label2!, style: regularTextStyle(Theme.of(context).textTheme.bodyMedium!.color!, true),): const SizedBox.shrink(),
              value2 != null? Text(value2!): const SizedBox.shrink(),
            ],
          ),
        ],
      ),
    );
  }
}

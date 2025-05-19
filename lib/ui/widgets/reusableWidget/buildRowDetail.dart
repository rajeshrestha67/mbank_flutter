import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

import '../../../configs/Dimens.dart';
import '../../../support/utils/managers/ImageManager.dart';

class BuildRowDetail extends StatelessWidget {
  final String label1;
  final String value1;
  final String? label2;
  final String? value2;

  const BuildRowDetail(
      {super.key,
      required this.label1,
      required this.value1,
      this.label2, this.value2});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: extraSmallPadding),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label1, style: regularTextStyle(Theme.of(context).textTheme.bodyMedium!.color!, true),),
              SizedBox(width: halfPadding),
              label2 != null? Text(label2!,textAlign: TextAlign.right ,style: regularTextStyle(Theme.of(context).textTheme.bodyMedium!
                  .color!, true),):
    const SizedBox.shrink(),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(value1)),
              SizedBox(width: halfPadding),
              value2 != null? Expanded(child: Text(value2 ?? "",textAlign: TextAlign.right,)): const SizedBox.shrink(),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';

import '../../configs/Strings.dart';

class TransactionDataItem extends StatelessWidget {
  final String title;
  final String detail;

  const TransactionDataItem(
      {Key? key, required this.title, required this.detail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontFamily: Strings.fontFamily,
              fontSize: regularTextSize,
              fontWeight: FontWeight.w600),
        ),
        Text(
          detail,
          style: const TextStyle(
              fontFamily: Strings.fontFamily,
              fontSize: smallTextSize,
              fontWeight: FontWeight.w600),
        )
      ],
    );
    ;
  }
}

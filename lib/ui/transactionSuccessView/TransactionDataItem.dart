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
    return Padding(
      padding: EdgeInsets.only(bottom: extraSmallMargin),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: smallTextSize,
                  fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(width: extraSmallMargin),
          Expanded(
            flex: 3,
            child: Text(
              detail,
              textAlign: TextAlign.right,
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: smallTextSize,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

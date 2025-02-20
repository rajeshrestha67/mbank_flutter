import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

import '../../configs/Strings.dart';

class ConfirmDataItem extends StatelessWidget {
  final String title;
  final String detail;

  const ConfirmDataItem({Key? key, required this.title, required this.detail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: regularTextStyle(Palette.textColor, false),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              detail,
              style: regularTextStyle(Palette.black, true),

            ),
          )
        ],
      ),
    );
  }
}

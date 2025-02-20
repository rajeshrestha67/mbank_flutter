import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

class BankTransferDataItem extends StatelessWidget {
  final String title;
  final String detail;

  const BankTransferDataItem(
      {Key? key, required this.title, required this.detail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(title,
                  style: regularTextStyle(Palette.textColor, false)),
            ),
            Expanded(
                child: Align(
              alignment: Alignment.topLeft,
              child:
                  Text(detail, style: regularTextStyle(Palette.black, false)),
            ))
          ],
        ),
        const SizedBox(height: halfPadding)
      ],
    );
  }
}

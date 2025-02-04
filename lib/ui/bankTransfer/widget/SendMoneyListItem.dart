import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/BankTransferOptionPojo.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../decoration/TextStyleManager.dart';

class SendMoneyListItem extends StatelessWidget {
  final BankTransferOptionPojo sendMoneyModel;

  const SendMoneyListItem({Key? key, required this.sendMoneyModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodySmall!.color;
    return SizedBox(
      height: 80,
      child: Card(
        child: Column(
          children: [
            Row(
              children: [
                const SizedBox(width: padding),
                Padding(
                  padding: const EdgeInsets.all(halfPadding),
                  child: Image.asset(
                    sendMoneyModel.image,
                    height: 30,
                    width: 30,
                    color: Palette.primaryColor,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(halfPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sendMoneyModel.title,
                          style: regularTextStyle(textColor!, true),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          sendMoneyModel.description,
                          style: regularTextStyle(textColor, false),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(padding),
                  child: Icon(
                    Icons.arrow_forward_ios_outlined,
                    size: 15,
                    color: Palette.primaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

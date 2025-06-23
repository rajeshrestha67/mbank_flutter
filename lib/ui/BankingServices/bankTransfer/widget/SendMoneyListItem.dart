import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/BankTransferOptionPojo.dart';

class SendMoneyListItem extends StatelessWidget {
  final BankTransferOptionPojo sendMoneyModel;

  const SendMoneyListItem({Key? key, required this.sendMoneyModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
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
                        style: regularTextStyle(context.regularTextColor, true),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        sendMoneyModel.description,
                        style: regularTextStyle(context.regularTextColor, false),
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
    );
  }
}

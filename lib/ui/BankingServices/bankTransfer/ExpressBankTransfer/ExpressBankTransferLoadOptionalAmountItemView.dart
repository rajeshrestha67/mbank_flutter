import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressNpsValidationDTORequestPojo.dart';

class ExpressBankTransferLoadOptionalAmountItemView extends StatelessWidget {
  final ExpressNpsAmountType npsAmountType;
  const ExpressBankTransferLoadOptionalAmountItemView({super.key, required this.npsAmountType});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2,right: 6),
          child: Container(
            width: 70,
            padding: const EdgeInsets.all(halfPadding),
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                border: Border.all(
                    width: 1, color: context.primaryColor
                )
            ),
            child: Text(
              npsAmountType.amount.toString(),
              style: regularTextStyle(context.primaryColor, true),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}

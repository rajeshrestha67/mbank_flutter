import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/ChooseNLoadOptionView/ChooseNLoadOptionModel.dart';

class nLoadOptionsListItem extends StatefulWidget {
  final ChooseNLoadOptionModelPojo choosenLoadOptionsModel;
  const nLoadOptionsListItem({Key? key, required this.choosenLoadOptionsModel})
      : super(key: key);

  @override
  State<nLoadOptionsListItem> createState() => _nLoadOptionsListItemState();
}

class _nLoadOptionsListItemState extends State<nLoadOptionsListItem> {
  @override
  Widget build(BuildContext context) {
    final choosenLoadOptionsModel = widget.choosenLoadOptionsModel;
    final textColor = Theme.of(context).textTheme.bodySmall!.color;
    return Card(
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(width: padding),
              Padding(
                padding: const EdgeInsets.all(halfPadding),
                child: Image.asset(
                  choosenLoadOptionsModel.image ?? 'assets/placeholder.png',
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
                        choosenLoadOptionsModel.name ?? "",
                        style: regularTextStyle(textColor!, true),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        choosenLoadOptionsModel.subTitle ?? "",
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
    );
  }
}

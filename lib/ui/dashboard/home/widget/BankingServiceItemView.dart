import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';

import '../../../../configs/Dimens.dart';
import '../../../../network/apiResponse/BankingServiceResponse.dart';

//Home top section item view
class BankingServiceItemView extends StatelessWidget {
  final BankingServiceDetails bankingServiceDetail;

  const BankingServiceItemView({Key? key, required this.bankingServiceDetail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: SizedBox(
        width: 110,
        child: Column(
          children: [
            Card(
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.network(
                  AppConstants.baseUrl + (bankingServiceDetail.imageUrl ?? ''),
                  height: 30,
                  width: 30,
                  color: Palette.primaryColor,
                ),
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Padding(
              padding: const EdgeInsets.all(3),
              child: Text(
                bankingServiceDetail.name ?? '',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: regularTextSize,
                    fontWeight: FontWeight.w500,
                    color: Palette.textColor),
              ),
            )
          ],
        ),
      ),
      onTap: () {
        Toastutils.showToast("${bankingServiceDetail.name} clicked");
      },
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';

import '../../../../network/apiResponse/BankingServiceResponse.dart';
import '../../../../network/apiResponse/CategoryResponse.dart';

//Home top section item view
class BankingServiceItemView extends StatelessWidget {
  final BankingServiceDetails bankingServiceDetail;

  const BankingServiceItemView({Key? key, required this.bankingServiceDetail})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: SizedBox(
        width: 100,
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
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
                style: const TextStyle(
                    fontFamily: Strings.fontFamily,
                    fontSize: Dimens.regularTextSize,
                    fontWeight: FontWeight.w500,
                    color: Palette.white),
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

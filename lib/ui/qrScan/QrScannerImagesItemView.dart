import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

class QrScannerImagesItemView extends StatelessWidget {
  final BankingServiceDetails bankingServiceDetails;
  const QrScannerImagesItemView({super.key, required this.bankingServiceDetails});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2,right: 6),
          child: Container(
            // width: 100,
            padding: const EdgeInsets.all(extraSmallPadding),
            child:Image.network(
              AppConstants.baseUrl + (bankingServiceDetails.imageUrl ?? ''),
              width: 100,
            ),
          ),
        ),
      ],
    );
  }
}

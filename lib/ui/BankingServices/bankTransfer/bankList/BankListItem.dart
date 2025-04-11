import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';

class BankListItem extends StatelessWidget {
  final BankDetails bankDetails;

  const BankListItem({Key? key, required this.bankDetails}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(padding),
      child: Row(
        children: [
          (bankDetails.iconUrl != null)
              ? loadImage(bankDetails.iconUrl, 35, 35)
              : Container(),
          const SizedBox(width: margin),
          Flexible(
            child: Text(
              bankDetails.bankName!,
              style: regularTextStyle(Palette.textColor, false),
            ),
          )
        ],
      ),
    );
  }

  Widget loadImage(String? endpoints, double height, double width) {
    return CachedNetworkImage(
      width: width,
      height: height,
      imageUrl: "$endpoints",
      placeholder: (context, url) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
      errorWidget: (context, url, error) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
    );
  }
}

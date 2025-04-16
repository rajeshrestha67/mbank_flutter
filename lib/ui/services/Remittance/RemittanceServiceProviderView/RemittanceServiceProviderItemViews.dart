import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceServiceProvider/RemittanceServices.dart';

class RemittanceServiceProviderItemViews extends StatelessWidget {
  final RemittanceServices? serviceDetails;
  const RemittanceServiceProviderItemViews({super.key, required this.serviceDetails});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(extraSmallPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CachedNetworkImage(
              height: 60,
              width: 60,
              imageUrl: AppConstants.baseUrl +
                  AppConstants.serviceImage +
                  (serviceDetails?.icon ?? ''),
              placeholder: (context, url) =>
                  Image.asset('assets/icons/ic_image_placeholder.png'),
              errorWidget: (context, url, error) =>
                  Image.asset('assets/icons/ic_image_placeholder.png'),
            ),
            SizedBox(height: extraSmallPadding,),
            Expanded(
              child: Text(serviceDetails?.service ?? "",
                style: regularTextStyle(Palette.black, false),
                maxLines: 2,
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }
}

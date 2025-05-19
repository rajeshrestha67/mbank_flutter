import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';


class ServiceItemView extends StatelessWidget {
  final Services service;

  const ServiceItemView({Key? key, required this.service}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String imageUrl = AppConstants.baseUrl + AppConstants.serviceImage + (service.icon ?? '');
    return Container(
      // height: 90,
      width: 90,
      child: Column(
        children: [
          SizedBox(height: extraSmallPadding,),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  // color: Palette.primaryColor,
                  height: 40,
                  width: 40,
                  placeholder: (context, url) => Image.asset('assets/icons/ic_image_placeholder.png'),
                  errorWidget: (context, url, error) => Image.asset('assets/icons/ic_image_placeholder.png'),
                )),
          ),
          Text(
            service.service ?? '',
            maxLines: 2,
            overflow: TextOverflow.clip,
            textAlign: TextAlign.center,
            style: smallTextStyle(Palette.black),
          )
        ],
      ),
    );
  }
}

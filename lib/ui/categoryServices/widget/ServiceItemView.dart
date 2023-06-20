import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../support/ConfigConstants/AppConstants.dart';

class ServiceItemView extends StatelessWidget {
  final Services service;

  const ServiceItemView({Key? key, required this.service}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String imageUrl =
        AppConstants.baseUrl + AppConstants.serviceImage + (service.icon ?? '');
    print('image url $imageUrl');
    return Container(
      height: 90,
      width: 90,
      child: Column(
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  height: 60,
                  width: 60,
                  placeholder: (context, url) =>
                      Image.asset('assets/icons/ic_image_placeholder.png'),
                  errorWidget: (context, url, error) =>
                      Image.asset('assets/icons/ic_image_placeholder.png'),
                )),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 4, right: 4, top: 2, bottom: 5),
            child: Text(
              service.service ?? '',
              maxLines: 2,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: smallTextSize,
                fontWeight: FontWeight.w600,
                fontFamily: Strings.fontFamily,
              ),
            ),
          )
        ],
      ),
    );
  }
}

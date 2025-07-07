import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';

class ViewAllCategoryServices extends StatefulWidget {
  final Services service;
  const ViewAllCategoryServices({super.key, required this.service});

  @override
  State<ViewAllCategoryServices> createState() => _ViewAllCategoryServicesState();
}

class _ViewAllCategoryServicesState extends State<ViewAllCategoryServices> {
  @override
  Widget build(BuildContext context) {
    String imageUrl = AppConstants.baseUrl + AppConstants.serviceImage + (widget.service.icon ?? '');
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: context.surfaceColor,
            shape: BoxShape.circle, // Circular shape
          ),
          child: Center(
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              // color: Palette.primaryColor,
              height: 40,
              width: 40,
              placeholder: (context, url) => Image.asset('assets/icons/ic_image_placeholder.png'),
              errorWidget: (context, url, error) => Image.asset('assets/icons/ic_image_placeholder.png'),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 1,right: 1),
          child: Container(
            width: 90,
            padding: const EdgeInsets.all(halfPadding),
            child: Text(
              widget.service.service.toString(),
              style: regularTextStyle(Palette.textColor, true),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}

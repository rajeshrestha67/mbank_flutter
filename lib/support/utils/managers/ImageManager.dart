import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../../configs/Palette.dart';
import '../../../network/ApiConstants.dart';

class ImageManager {
  Widget loadUserImage1(String url) {
    return SizedBox(
        height: 40,
        width: 40,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: url == ''
              ? Image.asset(
                  'assets/icons/ic_user_placeholder_colored.png',
                )
              : CachedNetworkImage(
                  fit: BoxFit.cover,
                  imageUrl: url,
                  placeholder: (context, url) => const Center(
                    child: CupertinoActivityIndicator(),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey[300],
                    child: Image.asset(
                      'assets/icons/ic_user_placeholder_colored.png',
                    ),
                  ),
                ),
        ));
  }

  Widget loadUserImage(String url, double radius) {

    double innerRadius = radius - 2;
    double rad = radius + 15;
    return CircleAvatar(
      backgroundColor: Palette.white,
      radius: radius,
      child: CircleAvatar(
        radius: innerRadius,
        child: CachedNetworkImage(
          imageUrl: url,
          placeholder: (context, url) => const CupertinoActivityIndicator(),
          imageBuilder: (context, image) => CircleAvatar(
            backgroundImage: image,
            radius: rad,
          ),
          errorWidget: (context, url, error) => CircleAvatar(
            backgroundColor: Colors.grey,
            radius: rad,
            child: Image.asset(
              'assets/icons/ic_user_placeholder_colored.png',
            ),
          ),
        ),
      ),
    );
  }

  Widget loadNetworkImage(String? endpoints, double height, double width) {
    return CachedNetworkImage(
      width: width,
      height: height,
      imageUrl: "${AppConstants.baseUrl}/$endpoints",
      placeholder: (context, url) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
      errorWidget: (context, url, error) => Image.asset(
        'assets/icons/ic_image_placeholder.png',
      ),
    );
  }
}

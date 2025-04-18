import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/Extensions.dart';

class GenericRemittanceSearchItemView extends StatelessWidget {
  final String name;
  const GenericRemittanceSearchItemView({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return displayView(name);
  }
  Widget displayView(String name) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18, // Avatar size
            backgroundColor: Palette.primaryColor, // Background color
            child: Text(
              name.getLetterInitials(), // Using the extension
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              name ?? 'No Name',
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget loadImage(String endpoints, double height, double width) {
    return CachedNetworkImage(
      width: width,
      height: height,
      imageUrl: endpoints,
      placeholder: (context, url) => Image.asset('assets/icons/ic_image_placeholder.png'),
      errorWidget: (context, url, error) => Image.asset('assets/icons/ic_image_placeholder.png'),
    );
  }
}

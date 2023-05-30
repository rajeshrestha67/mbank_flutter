import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

import '../../../../network/apiResponse/CategoryResponse.dart';

class CategoryItemView extends StatelessWidget {
  final CategoryDetails categoryDetails;

  const CategoryItemView({Key? key, required this.categoryDetails})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      width: 76,
      child: Column(
        children: [
          Card(
            child: Image.asset(
              'assets/icons/ic_image_placeholder.png',
              height: 50,
              width: 50,
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          Padding(
            padding: const EdgeInsets.all(3),
            child: Text(
              categoryDetails.name ?? '',
              style: const TextStyle(
                  fontFamily: Strings.fontFamily,
                  fontSize: Dimens.mediumTextSize,
                  color: Palette.white),
            ),
          )
        ],
      ),
    );
  }
}

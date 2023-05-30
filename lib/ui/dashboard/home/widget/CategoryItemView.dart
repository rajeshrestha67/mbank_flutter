import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';

import '../../../../network/apiResponse/CategoryResponse.dart';
import '../../../../support/ConfigConstants/AppConstants.dart';

class CategoryItemView extends StatelessWidget {
  final CategoryDetails categoryDetails;

  const CategoryItemView({Key? key, required this.categoryDetails})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        height: 76,
        width: 76,
        child: Column(
          children: [
            Image.network(
              AppConstants.baseUrl + (categoryDetails.imageUrl ?? ''),
              height: 40,
              width: 40,
              color: Palette.primaryColor,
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
                    fontSize: Dimens.smallTextSize,
                    fontWeight: FontWeight.w600,
                    color: Palette.textColor),
              ),
            )
          ],
        ),
      ),
      onTap: () {
        Toastutils.showToast("${categoryDetails.name} clicked");
      },
    );
  }
}

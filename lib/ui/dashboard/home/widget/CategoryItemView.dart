import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/decoration/TextStyleManager.dart';

import '../../../../network/apiResponse/CategoryResponse.dart';
import '../../../../support/ConfigConstants/AppConstants.dart';

class CategoryItemView extends StatelessWidget {
  final CategoryDetails categoryDetails;

  const CategoryItemView({Key? key, required this.categoryDetails})
      : super(key: key);

  @override
  Widget build(BuildContext context) {

    final textColor = Theme.of(context).textTheme.bodyText1!.color;
    return SizedBox(
      height: 76,
      width: 76,
      child: Column(
        children: [
          Image.network(
            AppConstants.baseUrl + (categoryDetails.imageUrl ?? ''),
            height: 40,
            width: 40,
            // color: Palette.primaryColor,
            color: Theme.of(context).iconTheme.color,
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            categoryDetails.name ?? '',
            // style: smallTextStyle(Palette.textColor),
            style: smallTextStyle(textColor!),
          )
        ],
      ),
    );
  }
}

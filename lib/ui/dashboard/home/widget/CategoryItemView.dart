import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';

import '../../../../network/apiResponse/CategoryResponse.dart';
import '../../../../support/ConfigConstants/AppConstants.dart';

class CategoryItemView extends StatelessWidget {
  final CategoryDetails categoryDetails;

  const CategoryItemView({Key? key, required this.categoryDetails})
      : super(key: key);


  @override
  Widget build(BuildContext context) {
    String? title = categoryDetails.name;
    // String? capitalizedTitle= title?.capitalize();
    String? capitalizedTitle=  title?.split(' ').map((word) => word.capitalize()).join(' ');
    final textColor = Theme.of(context).textTheme.bodySmall!.color;
    return Column(
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: context.surfaceColor,
            shape: BoxShape.circle, // Circular shape
          ),
          child: Center(
            child: Image.network(
              AppConstants.baseUrl + (categoryDetails.imageUrl ?? ''),
              height: 40,
              width: 40,
              color:Theme.of(context).iconTheme.color,
            ),
          ),
        ),

        const SizedBox(height: 4,),
        Text(
          capitalizedTitle ?? '',
          // style: smallTextStyle(Palette.textColor),
          style: smallTextStyle(textColor!),
        ),
      ],
    );
  }
}

extension StringExtensions on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}

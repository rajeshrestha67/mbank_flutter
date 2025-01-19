import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/network/apiResponse/EventResponseDetails.dart';
import 'package:mbank_app_flutter/ui/dashboard/more/more_category_list.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Palette.dart';
import '../../../../support/ConfigConstants/AppConstants.dart';
import '../../../../support/utils/ToastUtils.dart';

class EventItemView extends StatelessWidget {
  final EventResponseDetails details;

  const EventItemView({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        /*details.imageUrl != null
            ? loadBanner(AppConstants.baseUrl + details.imageUrl!)
            :*/ showEmptyBanner(),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            details.description ?? '',
            style: TextStyle(fontSize: 11, color: Theme.of(context).textTheme.bodySmall!.color),
          ),
        )
      ],
    );
  }

  Widget loadBanner(String url) {
    return GestureDetector(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(cardRadius),
        child: Image.network(
          url,
          fit: BoxFit.fill,
          height: 100,
          width: 100,
        ),
      ),
      onTap: () {
        Toastutils.showToast("show banner details");
      },
    );
  }

  Widget showEmptyBanner() {
    return Image(
      height: 50,
      width: 50,
      image: AssetImage('assets/images/img_image_placeholder.png'),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationView/NotificationViewDetails.dart';

class NotificationNoticeItemView extends StatelessWidget {
  final NotificationViewDetails noticeDetails;
  const NotificationNoticeItemView({super.key,required this.noticeDetails});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(smallPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(noticeDetails.title.toString(), style: regularTextStyle(Palette.primaryColor, true),),
          SizedBox(height: extraSmallPadding,),
          Text(noticeDetails.coopDetailType.toString(), style: regularTextStyle(Palette.textColor, false),),
          SizedBox(height: extraSmallPadding,),
          noticeDetails.url != null ?
          CachedNetworkImage(
            imageUrl: "${AppConstants.baseUrl.substring(0, AppConstants.baseUrl.length - 1)}${noticeDetails.url}" ?? "",
            height: 160,
            width: double.infinity,
            color: Palette.primaryColor,
            placeholder: (context, url) => Image.asset('assets/icons/ic_image_placeholder.png'),
            errorWidget: (context, url, error) => Image.asset('assets/icons/ic_image_placeholder.png'),
          ) : SizedBox.shrink(),
          SizedBox(height: padding,),
          DottedDivider(color: Palette.grey,),
        ],
      ),
    );
  }
}

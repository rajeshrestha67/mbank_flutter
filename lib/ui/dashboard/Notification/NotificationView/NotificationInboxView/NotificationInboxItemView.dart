import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/DateTimeUtility.dart';
import 'package:mbank_app_flutter/ui/custom/divider/DottedDivider.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Model/NotificationInboxView/NotificatioinInboxDetail.dart';

class NotificationInboxItemView extends StatelessWidget {
  final NotificatioinInboxDetail inboxDetails;
  const NotificationInboxItemView({super.key,required this.inboxDetails});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(smallPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(inboxDetails.title.toString(), style: regularTextStyle(Palette.primaryColor, true),),
          SizedBox(height: extraSmallPadding,),
          Text(inboxDetails.body.toString(), style: regularTextStyle(Palette.textColor, false),),
          SizedBox(height: extraSmallPadding,),
          Text(DateTimeUtility.getFormatedDate(DateTime.parse(inboxDetails.date ?? ""), DateTimeUtility.FORMAT_7), style:
          smallTextStyle(Palette
              .grey),),
          SizedBox(height: extraSmallPadding,),
          inboxDetails.imageUrl != null ?
          CachedNetworkImage(
            imageUrl: "${AppConstants.baseUrl.substring(0, AppConstants.baseUrl.length - 1)}${inboxDetails.imageUrl}" ?? "",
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

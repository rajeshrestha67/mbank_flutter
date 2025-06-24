import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/RouteGenerator.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/support/utils/managers/ImageManager.dart';
import 'package:mbank_app_flutter/theme/themeBloc/theme_bloc.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/ProfileDetailsView.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/NotificationView/NotificationView.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../support/RouteContants.dart';

class BankBannerView extends StatelessWidget {
  const BankBannerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      // decoration: getBackgroundWithPrimaryColor(context),
      child: bannerParentView(context),
    );
  }
}

Widget bannerParentView(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 50, width: 50),
        Expanded(
          child: Image.asset(
            '${AssetsManager.getAssetFilePath()}img_bank_banner.png',
            height: bankBannerHeight,
            color: Colors.white,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
          child: GestureDetector(
            onTap: () {
              navigateToPage(context, NotificationView());
            },
            child: Image.asset(
              '${AssetsManager.getIconDir()}ic_bell_notification.png',
              height: 24,
              width: 24,
              color: Palette.white,
            ),
          ),
        ),
      ],
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/ProfileDetailsView.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/NotificationView/NotificationView.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../support/utils/managers/ImageManager.dart';
import '../../z_test_UI/TestUI.dart';

class BankBannerView extends StatelessWidget {
  const BankBannerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: 70,
      width: width,
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        // decoration: getBackgroundWithPrimaryColor(context),
        child: bannerParentView(context),
      ),
    );
  }
}

Widget bannerParentView(BuildContext context) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTap: () {
            /* Navigator.of(context)
                .push(MaterialPageRoute(builder: (context) => TestUI()));*/

            Navigator.of(context).push(MaterialPageRoute(builder: (context) => ProfileDetailsView(titleName: "Account Info")));
          },
          child: SizedBox(
            height: 35,
            child: ImageManager().loadUserImage('https://mf.b37mrtl.ru/rbthmedia/images/2023.01/article/63c54448fa390f007f458924.jpg'),
          ),
        ),
      ),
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
          onTap: (){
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
  );
}

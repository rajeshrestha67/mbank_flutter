import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/theme/themeController.dart';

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
  final ThemeController themeController = Get.find();
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        // child: IconButton(
        //   icon: Obx(() {
        //     return themeController.themeMode.value == ThemeMode.dark
        //         ? const Icon(
        //       Icons.sunny,
        //       color: Colors.white,
        //     )
        //         : const Icon(
        //       Icons.nightlight,
        //       color: Colors.white,
        //     );
        //   }),
        //   onPressed: () {
        //     // Toggle theme mode when the icon is pressed
        //     themeController.themeMode.value =
        //     themeController.themeMode.value == ThemeMode.dark
        //         ? ThemeMode.light
        //         : ThemeMode.dark;
        //   },
        // ),
        child: GestureDetector(
          onTap: () {
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (context) => TestUI()));
          },
          child: SizedBox(
            height: 35,
            child: ImageManager().loadUserImage(
                'https://imagesvc.meredithcorp.io/123v3/mm/image?url=https%3A%2F%2Fstatic.onecms.io%2Fwp-content%2Fuploads%2Fsites%2F47%2F2021%2F06%2F14%2Fsiberian-husky-puppy-grass-146571433-2000.jpg'),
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
        padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 12),
        child: Image.asset(
          '${AssetsManager.getIconDir()}ic_bell_notification.png',
          height: 24,
          width: 24,
          color: Palette.white,
        ),
      ),
    ],
  );
}

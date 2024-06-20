import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/theme/themeController.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';

class BankBannerView extends StatelessWidget {
  const BankBannerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: 70,
      width: width,
      child: Container(
        // decoration: getBackgroundWithPrimaryColor(context),
        child: bannerParentView(),
      ),
    );
  }
}

Widget bannerParentView() {
  final ThemeController themeController = Get.find();
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      IconButton(
        icon: Obx(() {
          return themeController.themeMode.value == ThemeMode.dark
              ? const Icon(
            Icons.sunny,
            color: Colors.white,
          )
              : const Icon(
            Icons.nightlight,
            color: Colors.white,
          );
        }),
        onPressed: () {
          // Toggle theme mode when the icon is pressed
          themeController.themeMode.value =
          themeController.themeMode.value == ThemeMode.dark
              ? ThemeMode.light
              : ThemeMode.dark;
        },
      ),
      Expanded(
        child: Container(
          decoration: bankBannerDecoration(),
          child: Image.asset(
            '${AssetsManager.getAssetFilePath()}img_bank_banner.png',
            height: bankBannerHeight,
            color: Colors.white,
          ),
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

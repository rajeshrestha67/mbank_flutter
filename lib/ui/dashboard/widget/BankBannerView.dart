import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';

class BankBannerView extends StatelessWidget {
  const BankBannerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      height: 70,
      width: width,
      child: Container(
        decoration: getbackgroundWithPrimaryColor(),
        child: bannerParentView(),
      ),
    );
  }
}

Widget bannerParentView() {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          '${AssetsManager.getIconDir()}ic_menu.png',
          height: 32,
          width: 32,
          color: Palette.white,
        ),
      ),
      Expanded(
        child: Container(
          decoration: bankBannerDecoration(Palette.white),
          child: Image.asset(
            '${AssetsManager.getAssetFilePath()}img_bank_banner.png',
            height: bankBannerHeight,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset(
          '${AssetsManager.getIconDir()}ic_bell.png',
          height: 32,
          width: 32,
          color: Palette.white,
        ),
      ),
    ],
  );
}

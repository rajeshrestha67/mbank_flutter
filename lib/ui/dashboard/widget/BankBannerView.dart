import 'package:flutter/cupertino.dart';

import '../../../configs/Dimens.dart';

class BankBannerView extends StatelessWidget {
  const BankBannerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      child: Image.asset(
        'assets/images/img_bank_banner.png',
        height: Dimens.bankBannerHeight,
    width: width,  ),
    );
  }
}

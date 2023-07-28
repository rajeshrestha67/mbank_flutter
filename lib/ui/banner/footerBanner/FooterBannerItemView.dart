import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/apiResponse/FooterBannerResponse.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';

class FooterBannerItemView extends StatelessWidget {
  final FooterBannerDetail detail;

  const FooterBannerItemView({
    Key? key,
    required this.detail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
        width: width,
        height: 130,
        child: detail.image != null
            ? loadBanner(AppConstants.baseUrl + detail.image!)
            : showEmptyBanner());
  }

  Widget loadBanner(String url) {
    return GestureDetector(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(cardRadius),
        child: Image.network(
          url,
          fit: BoxFit.fill,
        ),
      ),
      onTap: () {
        Toastutils.showToast("show banner details");
      },
    );
  }

  Widget showEmptyBanner() {
    return const Card(
      child: Image(
        height: 160,
        image: AssetImage('assets/images/img_place_holder.png'),
      ),
    );
  }
}

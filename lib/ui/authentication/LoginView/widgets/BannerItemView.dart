import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

class BannerItemView extends StatelessWidget {
  final Detail detail;

  const BannerItemView({
    Key? key,
    required this.detail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
        width: width,
        height: 160,
        child: detail.image != null
            ? loadBanner(AppConstants.baseUrl + detail.image!)
            : showEmptyBanner());
  }

  Widget loadBanner(String url) {
    AppLog.i("tag", "url: $url");
    return GestureDetector(
      child: Image.network(url),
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

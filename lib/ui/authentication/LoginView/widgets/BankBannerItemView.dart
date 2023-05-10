import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/support/utils/ToastUtils.dart';

import '../../../../network/ApiConstants.dart';

class BankBannerItemView extends StatelessWidget {
  final Detail detail;

  final String baseUrl = "http://172.16.55.3:9091/";

  const BankBannerItemView({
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
            ? loadBankBanner(baseUrl + detail.image!)
            : showEmptyBanner());
  }

  Widget loadBankBanner(String url) {
    return GestureDetector(
      child: Image.network(url),
      onTap: () {
        Toastutils().showToast("show banner details");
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

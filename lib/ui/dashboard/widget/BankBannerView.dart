import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/support/RouteGenerator.dart';
import 'package:mbank_app_flutter/support/utils/AssetsManager.dart';
import 'package:mbank_app_flutter/theme/themeBloc/theme_bloc.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../../support/RouteContants.dart';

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
        child: bannerParentView(context),
      ),
    );
  }
}

Widget bannerParentView(BuildContext context) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      IconButton(
        icon: Icon(
          context.read<ThemeBloc>().state == ThemeMode.dark
              ? Icons.nights_stay
              : Icons.wb_sunny,
        ),
        color: Colors.white,
        onPressed: () {
          bool isDarkMode = context.read<ThemeBloc>().state == ThemeMode.dark;
          context.read<ThemeBloc>().add(
            ThemeChanged(!isDarkMode),
          );
          Future.delayed(const Duration(milliseconds: 90), () {
            Navigator.pushNamed(context, RouteConstants.loginViewRedesign);
          });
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
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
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

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

import '../../../configs/Dimens.dart';
import '../widget/BankBannerView.dart';

class More extends StatefulWidget {
  const More({Key? key}) : super(key: key);

  @override
  State<More> createState() => _MoreState();
}

class _MoreState extends State<More> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Palette.backgroundColor,
      height: double.infinity,
      child: Column(
        children: [
          const BankBannerView(),
          Expanded(
              child: Stack(
            children: [
              Container(
                height: 80,
                decoration: getRoundEdgesBottom(),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: Dimens.padding,
                  top: Dimens.padding,
                  right: Dimens.padding,
                  bottom: 65,
                ),
                child: Container(
                  height: double.infinity,
                  decoration: getCircularEdgeWhiteBg(),
                ),
              )
            ],
          )),
        ],
      ),
    );
  }
}

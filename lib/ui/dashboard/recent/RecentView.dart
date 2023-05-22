import 'package:flutter/cupertino.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../decoration/Styles.dart';
import '../widget/BankBannerView.dart';

class RecentView extends StatefulWidget {
  const RecentView({Key? key}) : super(key: key);

  @override
  State<RecentView> createState() => _RecentViewState();
}

class _RecentViewState extends State<RecentView> {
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

import 'package:flutter/cupertino.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../decoration/Styles.dart';
import '../widget/BankBannerView.dart';

class ScanAndPayView extends StatefulWidget {
  const ScanAndPayView({Key? key}) : super(key: key);

  @override
  State<ScanAndPayView> createState() => _ScanAndPayViewState();
}

class _ScanAndPayViewState extends State<ScanAndPayView> {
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

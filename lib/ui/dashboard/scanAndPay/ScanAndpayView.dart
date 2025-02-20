import 'package:flutter/cupertino.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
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
                    decoration: getRoundEdgesBottom(context),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: padding,
                      top: padding,
                      right: padding,
                      bottom: 65,
                    ),
                    child: Container(
                      height: double.infinity,
                      decoration: getCircularEdgeWhiteBg(context),
                    ),
                  )
                ],
              )),
        ],
      ),
    );
  }
}

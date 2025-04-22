import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/ui/dashboard/recent/RecentItemView.dart';
import '../../../configs/Dimens.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
import '../widget/BankBannerView.dart';


class RecentView extends StatefulWidget {
  const RecentView({Key? key}) : super(key: key);

  @override
  State<RecentView> createState() => _RecentViewState();
}

bool transaction = true;

class _RecentViewState extends State<RecentView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Palette.backgroundColor,
      color: Theme.of(context).colorScheme.surface,
      height: double.infinity,
      child: Column(
        children: [
          // const BankBannerView(),
          Expanded(
            child: Stack(
              children: [
                SizedBox(
                  height: 300,
                  child: ClipPath(
                    clipper: BottomCircularClipper(),
                    child: CustomPaint(
                      painter: AbstractBackgroundPainter(),
                      child: const Column(
                        children: [
                          BankBannerView(),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: padding,
                    top: 100,
                    right: padding,
                    bottom: 65,
                  ),
                  child: Container(
                    // height: double.infinity,
                    height: MediaQuery.of(context).size.height,
                    decoration: getCircularEdgeWhiteBg(context),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 10.0, right: 10.0, top: 20, bottom: 20),
                      child: ListView.builder(
                          itemCount: 2,
                          itemBuilder: (BuildContext context, int index) {
                            return RecentItemView();
                          }),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mbank_app_flutter/ui/decoration/Styles.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Strings.dart';
import '../../customContainerDesign/abstract_background_painter.dart';
import '../../customContainerDesign/bottom_circular_clipper.dart';
import '../../favorites/FavoritesView.dart';
import '../bank/model/BankingDetails.dart';
import '../widget/BankBannerView.dart';

// List<BankingDetails> details = [
//   BankingDetails(
//       image: 'assets/icons/ic_favourites.png', name: Strings.favorites),
//   BankingDetails(
//       image: 'assets/icons/ic_discount_calculator.png',
//       name: Strings.discountCalculator),
//   BankingDetails(
//       image: 'assets/icons/ic_emi_calculator.png', name: Strings.emiCalculator),
// ];

class More extends StatefulWidget {
  const More({Key? key}) : super(key: key);

  @override
  State<More> createState() => _MoreState();
}

class _MoreState extends State<More> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // color: Palette.backgroundColor,
      height: double.infinity,
      child: Column(
        children: [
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
                    height: double.infinity,
                    decoration: getCircularEdgeWhiteBg(context),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const FavoritesView(),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 60,
                                      width: 60,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Palette.primaryColor
                                              .withOpacity(0.1)),
                                      child: Center(
                                          child: Image.asset(
                                        'assets/icons/ic_favourites.png',
                                        // color: Palette.primaryColor,
                                        color:
                                            Theme.of(context).iconTheme.color,
                                        height: 30,
                                        width: 30,
                                      )),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      AppLocalizations.of(context)!.favorites,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: Theme.of(context)
                                              .textTheme
                                              .bodyText1!
                                              .color,
                                          fontSize: 12,
                                          fontFamily: Strings.fontFamily,
                                          fontWeight: FontWeight.normal),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Container(
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Palette.primaryColor
                                            .withOpacity(0.1)),
                                    child: Center(
                                        child: Image.asset(
                                      'assets/icons/ic_discount_calculator.png',
                                      // color: Palette.primaryColor,
                                      color: Theme.of(context).iconTheme.color,
                                      height: 30,
                                      width: 30,
                                    )),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    AppLocalizations.of(context)!
                                        .discountCalculator,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: Theme.of(context)
                                            .textTheme
                                            .bodyText1!
                                            .color,
                                        fontSize: 12,
                                        fontFamily: Strings.fontFamily,
                                        fontWeight: FontWeight.normal),
                                  )
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Palette.primaryColor
                                            .withOpacity(0.1)),
                                    child: Center(
                                        child: Image.asset(
                                      'assets/icons/ic_emi_calculator.png',
                                      // color: Palette.primaryColor,
                                      color: Theme.of(context).iconTheme.color,
                                      height: 30,
                                      width: 30,
                                    )),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    AppLocalizations.of(context)!.emiCalculator,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyText1!
                                          .color,
                                      fontSize: 12,
                                      fontFamily: Strings.fontFamily,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/support/decoration/Styles.dart';
import 'package:mbank_app_flutter/ui/MoreServices/favorites/FavoritesView.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Strings.dart';
import '../bank/model/BankingDetails.dart';
import '../widget/BankBannerView.dart';

List<BankingDetails> details = [
  BankingDetails(
      image: 'assets/icons/ic_favourites.png', name:Strings.favorites),
  BankingDetails(image: 'assets/icons/ic_discount_calculator.png', name: Strings.discountCalculator),
  BankingDetails(image: 'assets/icons/ic_emi_calculator.png', name: Strings.emiCalculator),

];

class MoreCategoryListView extends StatefulWidget {
  const MoreCategoryListView({super.key});

  @override
  State<MoreCategoryListView> createState() => _MoreCategoryListViewState();
}

class _MoreCategoryListViewState extends State<MoreCategoryListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppToolbarView(titleName: 'More View',),
            Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: padding,
                    top: padding,
                    right: padding,
                    bottom: 65,
                  ),
                  child: Container(
                    height: double.infinity,
                    decoration: getCircularEdgeWhiteBg(context),
                    child:  Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (context) =>  const FavoritesView()));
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
                                          color: Palette.primaryColor.withOpacity(0.1)
                                      ),
                                      child: Center(child: Image.asset('assets/icons/ic_favourites.png',color: Palette.primaryColor,height: 30,width: 30,)),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    const Text(Strings.favorites,textAlign:TextAlign.center,style: TextStyle(fontSize: 12,fontFamily: Strings.fontFamily,
                                        fontWeight: FontWeight.normal),)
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
                                        color: Palette.primaryColor.withOpacity(0.1)
                                    ),
                                    child: Center(child: Image.asset('assets/icons/ic_discount_calculator.png',color: Palette.primaryColor,height: 30,width: 30,)),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  const Text(Strings.discountCalculator,textAlign:TextAlign.center,style: TextStyle(fontSize: 12, fontFamily: Strings.fontFamily,
                                      fontWeight: FontWeight.normal),)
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
                                        color: Palette.primaryColor.withOpacity(0.1)
                                    ),
                                    child: Center(child: Image.asset('assets/icons/ic_emi_calculator.png',color: Palette.primaryColor,height: 30,width: 30,)),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  const Text(Strings.emiCalculator,textAlign:TextAlign.center,style: TextStyle(fontSize: 12,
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
                )),
          ],
        ),
      ),
    );
  }
}

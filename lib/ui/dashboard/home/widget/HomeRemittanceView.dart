import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/support/NavigationService.dart';
import 'package:mbank_app_flutter/support/decoration/TextStyleManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/BuildContextExtensions.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/RemittanceServiceProviderView/RemittanceDetailsReceiveView.dart';

class HomeRemittanceView extends StatefulWidget {
  final bool isRemittanceNew;
  const HomeRemittanceView({super.key, required this.isRemittanceNew});

  @override
  State<HomeRemittanceView> createState() => _HomeRemittanceViewState();
}

class _HomeRemittanceViewState extends State<HomeRemittanceView> {
  @override
  Widget build(BuildContext context) {

    return Container(
      color: context.backgroundColor,
      width: double.infinity,
      height: 70,
      padding: EdgeInsets.all(smallPadding),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.red.shade100,
                borderRadius: BorderRadius.circular(8)
              ),
              padding: EdgeInsets.all(extraSmallPadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                      "assets/icons/ic_homeSendRemittance.png",
                      height: 50,
                      width: 50,
                    ),
                  Expanded(
                    child: Text("Send Remittance",style: smallTextStyle(Palette.black),
                      maxLines: 2,),
                  ),
                 SizedBox(width: extraSmallMargin)
                ],
              )
            ),
          ),
          SizedBox(width: extraSmallMargin,),
          Expanded(
            child: Stack(
              children: [
                GestureDetector(
                  onTap: (){
                    navigateToPage(context, RemittanceServiceProviderView());
                  },
                  child: Container(
                      decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      padding: EdgeInsets.all(extraSmallPadding),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/icons/ic_homeReceiveRemittance.png",
                            height: 50,
                            width: 50,
                          ),
                          Expanded(
                            child: Text("Receive Remittance",
                              style: smallTextStyle(Palette.black),
                              maxLines: 2,
                            ),
                          ),
                          SizedBox(width: extraSmallMargin)
                        ],
                      )
                  ),
                ),
                widget.isRemittanceNew ?
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    width: 30,
                    height: 15,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6)
                    ),
                    padding: EdgeInsets.all(1),
                    child: Text("New",
                      style: extraSmallTextStyle(Palette.white),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ) : SizedBox.shrink()
              ],
            ),
          )
        ],
      ),
    );
  }
}

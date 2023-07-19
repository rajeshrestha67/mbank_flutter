import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';

import '../../../configs/Dimens.dart';
import '../../../configs/Palette.dart';
import '../../decoration/Styles.dart';
import '../widget/BankBannerView.dart';

class RecentView extends StatefulWidget {
  const RecentView({Key? key}) : super(key: key);

  @override
  State<RecentView> createState() => _RecentViewState();

}
bool transaction=false;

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
                      left: padding,
                      top: padding,
                      right: padding,
                      bottom: 65,
                    ),
                    child: Container(
                      height: double.infinity,
                      decoration: getCircularEdgeWhiteBg(),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10.0,right: 10.0,top: 20,bottom: 20),
                        child: ListView.builder(
                          itemCount: 10,
                            itemBuilder: (BuildContext context,int index){
                              return Card(
                                elevation: 2,
                                child: Container(
                                  height: 60,
                                  margin: const EdgeInsets.only(left: 10.0,right: 10.0,top: 5,bottom: 5),
                                  decoration: getCircularEdgeWhiteBg(),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Stack(clipBehavior: Clip.none, children: [
                                        Container(
                                          width: 50,
                                          height: 50,
                                          decoration: BoxDecoration(
                                            color: Palette.primaryColor.withOpacity(0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child:  Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: Image.asset('assets/images/profile_img.jpeg',height: 20,width: 20,),

                                          ),
                                        ),
                                        Positioned(
                                          left: 35,
                                          top: 35,
                                          child: Container(
                                            width: 12,
                                            height: 12,
                                            decoration:  BoxDecoration(
                                                borderRadius: const BorderRadius.all(Radius.circular(8)),

                                                  color: transaction?Palette.success:Palette.failed,
                                                ),
                                            child:  Center(
                                              child: Icon(transaction?
                                                Icons.check:Icons.close,
                                                color: Palette.white,
                                                size: 10,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ]),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Expanded(
                                        flex: 4,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: const [
                                            Text(Strings.smartCell,style: TextStyle(fontSize: 14,fontWeight: FontWeight.normal,fontFamily: Strings.fontFamily,
                                            ),),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Text(Strings.customerNumberTest,style: TextStyle(fontSize: 12,fontFamily: Strings.fontFamily,
                                                fontWeight: FontWeight.normal),),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Text(Strings.dateTest,style: TextStyle(fontSize: 12,                    fontFamily: Strings.fontFamily,
                                                fontWeight: FontWeight.normal),),
                                            Expanded(
                                              child: SizedBox(
                                                height: 5,
                                              ),
                                            ),



                                          ],
                                        ),
                                      ),
                                       Flexible(child: Text('20.0 Cancelled with Refund',textAlign: TextAlign.right,style: TextStyle(color:transaction?Palette.success:Palette.failed,fontSize: 12,                    fontFamily: Strings.fontFamily,
                                           fontWeight: FontWeight.normal),)),

                                    ],
                                  ),

                                ),
                              );


                        }),
                      ),
                    ),
                  )
                ],
              )),
        ],
      ),
    );
  }
}

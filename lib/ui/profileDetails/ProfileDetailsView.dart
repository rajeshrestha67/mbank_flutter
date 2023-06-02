import 'package:flutter/material.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';
import '../custom/CustomToolBar/CustomToolbar.dart';

class ProfileDetailsView extends StatelessWidget {
  const ProfileDetailsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.primaryColor.withOpacity(0.1),
          child: Column(
            children: [
              const CustomToolbarView(titleName: Strings.profile),
              Container(
                margin: const EdgeInsets.only(top: 10.0, left: 20.0, right: 20.0),
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Palette.white,
                  borderRadius: BorderRadius.all(Radius.circular(12)
                     ),
                ),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20.0,
                    ),
                    SizedBox(
                      child: Stack(children: <Widget>[
                        Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            border:
                                Border.all(color: Palette.primaryColor, width: 1),
                            shape: BoxShape.circle,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(3.0),
                            child: CircleAvatar(
                              radius: 100,
                              backgroundImage:
                                  AssetImage('assets/images/profile_img.jpeg'),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(8)),
                                color: Palette.white,
                                border: Border.all(
                                  color: Palette.primaryColor,
                                  width: 1.5,
                                )),
                            child: const Center(
                              child: Icon(
                                Icons.add,
                                color: Palette.primaryColor,
                                size: 15,
                              ),
                            ),
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Center(
                        child: Text(
                      Strings.customerNameTest,
                      style: TextStyle(
                          color: Palette.textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    )),
                    const SizedBox(
                      height: 10,
                    ),
                    const Center(
                        child: Text(
                      Strings.customerNumberTest,
                      style: TextStyle(
                          color: Palette.textColor,
                          fontSize: 14,
                          fontWeight: FontWeight.normal),
                    )),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      height: 80,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Palette.primaryColor.withOpacity(0.5),
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12)),
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(left: 90,right: 90,top: 15,bottom: 15),
                        height: 20,
                        decoration: const BoxDecoration(
                            color: Palette.white,
                            borderRadius: BorderRadius.all(Radius.circular(12))
                        ),

                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10.0,right: 10.0),
                              child: Row(
                                children:  const [
                                 Icon(Icons.qr_code,size: 30,color: Palette.black,),
                                  SizedBox(
                                    width: 4,
                                  ),
                                  Text(Strings.showQr,style: TextStyle(fontSize: 12),),
                                ],
                              ),
                        ),
                          ),
                      ),
                    ),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

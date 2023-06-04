import 'package:flutter/material.dart';

import '../../configs/Palette.dart';
import '../../configs/Strings.dart';
import '../custom/CustomToolBar/CustomToolbar.dart';

class ProfileDetailsView extends StatefulWidget {
  const ProfileDetailsView({Key? key}) : super(key: key);

  @override
  State<ProfileDetailsView> createState() => _ProfileDetailsViewState();
}

class _ProfileDetailsViewState extends State<ProfileDetailsView>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Palette.primaryColor.withOpacity(0.1),
          child: Column(
            children: [
              const CustomToolbarView(titleName: Strings.profile),
              mainProfileView(),
            ],
          ),
        ),
      ),
    );
  }

  Widget mainProfileView() {
    return Expanded(
        child: SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(
                top: 10.0, left: 20.0, right: 20.0, bottom: 10),
            decoration: const BoxDecoration(
              color: Palette.white,
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  height: 20,
                ),
                Stack(clipBehavior: Clip.none, children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      border: Border.all(color: Palette.primaryColor, width: 1),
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
                    left: 70,
                    top: 70,
                    child: Container(
                      width: 20,
                      height: 20,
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
                const SizedBox(
                  height: 10,
                ),
                const SizedBox(
                  child: Text(
                    Strings.customerNameTest,
                    style: TextStyle(
                        color: Palette.textColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const SizedBox(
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
                  height: 60,
                  decoration: const BoxDecoration(
                      color: Palette.primaryColor,
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(12),
                          bottomLeft: Radius.circular(12))),
                  child: Center(
                    child: Container(
                      height: 40,
                      decoration: const BoxDecoration(
                          color: Palette.white,
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.qr_code_sharp, size: 15),
                            SizedBox(
                              width: 4,
                            ),
                            Text(
                              Strings.showQr,
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 500,
            child: configureTabLayout(),
          ),
        ],
      ),
    ));
  }

  Widget configureTabLayout() {
    TabController _tabController = TabController(length: 3, vsync: this);
    return Container(
      margin: const EdgeInsets.only(top: 10.0, left: 20.0, right: 20.0),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: Palette.white,
            child: Align(
              alignment: Alignment.center,
              child: TabBar(
                controller: _tabController,
                labelColor: Palette.textColor,
                isScrollable: false,
                labelPadding: const EdgeInsets.only(left: 15.0, right: 15.0),
                indicatorColor: Palette.primaryColor,
                indicatorSize: TabBarIndicatorSize.label,
                unselectedLabelColor: Palette.grey,
                labelStyle: const TextStyle(fontSize: 12),
                tabs: const [
                  Tab(
                    text: Strings.generalInfo,
                  ),
                  Tab(
                    text: Strings.accountList,
                  ),
                  Tab(
                    text: Strings.contactUs,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: SizedBox(
              child: TabBarView(
                controller: _tabController,
                children: [
                  generalInfo(),
                  Text('Account List'),
                  Text('Contact Us'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget generalInfo() {
    return Container(
      decoration: const BoxDecoration(
        color: Palette.white,
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(
                left: 10.0, right: 10.0, top: 10.0, bottom: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Expanded(
                  flex: 1,
                  child: SizedBox(
                      child: Icon(
                    Icons.account_circle_outlined,
                    size: 30,
                    color: Palette.primaryColor,
                  )),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        Strings.personalDetails,
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.normal),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        'Phone Number, Name, Address etc. ',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                            color: Palette.grey),
                        maxLines: 4,
                      )
                    ],
                  ),
                ),
                const Expanded(
                  flex: 1,
                  child: Icon(
                    Icons.keyboard_arrow_down_outlined,
                    size: 30,
                    color: Palette.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: Palette.grey.withOpacity(0.2),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text('name:'+Strings.customerNameTest,)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

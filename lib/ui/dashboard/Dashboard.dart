import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuth.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/dashboard/bank/BankView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/HomeView.dart';
import 'package:mbank_app_flutter/ui/dashboard/more/MoreView.dart';
import 'package:mbank_app_flutter/ui/dashboard/recent/RecentView.dart';
import 'package:mbank_app_flutter/ui/dashboard/scanAndPay/ScanAndpayView.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int selectedIndex = 0;
  int counter = 0;

  @override
  void initState() {
    super.initState();
    //loadUser();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      const HomeView(),
      const BankView(),
      const ScanAndPayView(),
      const RecentView(),
      const More()
    ];
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        /*body: SafeArea(
          child: Center(
              child: Container(
            color: Palette.grey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text('you have pushed the button'), Text('$counter')],
            ),
          )),
          bottom: false,
        ),*/
        drawer: Drawer(
          child: Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    color: Palette.primaryColor.withOpacity(0.1),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 30.0, left: 10.0, right: 10.0, bottom: 10.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: CircleAvatar(
                                  radius: 35,
                                  backgroundColor:
                                      Palette.primaryColor.withOpacity(0.1),
                                  child: Center(
                                    child: Image.asset(
                                        'assets/images/img_coop_logo.png',
                                        fit: BoxFit.cover,
                                        width: 35,
                                        height: 35,
                                        color: Palette.primaryColor),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Hello, Barkha',
                                      style: TextStyle(
                                          color: Palette.textColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.normal),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    const Text(
                                      '9861155515',
                                      style: TextStyle(color: Palette.textColor),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Container(
                                      color: Palette.primaryColor,
                                      height: 30,
                                      width: 100,
                                      child: const Center(
                                          child: Text(
                                        'View Profile',
                                        style: TextStyle(
                                          color: Palette.white,
                                        ),
                                      )),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 10.0, left: 10.0, right: 10.0, bottom: 20.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Palette.primaryColor.withOpacity(0.4),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(12)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  top: 15.0, left: 15.0, right: 15.0, bottom: 20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    Strings.availableBalance,
                                    style: TextStyle(
                                        color: Palette.textColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    Strings.currency + "25.0",
                                    style: TextStyle(
                                        color: Palette.textColor,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  sideNavListView(),
                ],
              ),
            ),
          ),
        ),
        body: IndexedStack(
          index: selectedIndex,
          children: screens,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingActionButton(
          backgroundColor: Palette.primaryColor,
          onPressed: () {},
          child: Icon(Icons.qr_code_scanner),
        ),
        bottomNavigationBar: BottomAppBar(
          shape: CircularNotchedRectangle(),
          color: Palette.white.withAlpha(255),
          elevation: 0,
          child: BottomNavigationBar(
            elevation: 0,
            // backgroundColor: Theme.of(context).primaryColor.withAlpha(0),
            backgroundColor: Palette.white.withAlpha(0),
            type: BottomNavigationBarType.fixed,
            selectedIconTheme: IconThemeData(color: Palette.primaryColor),
            selectedItemColor: Palette.primaryColor,
            unselectedIconTheme: IconThemeData(color: Palette.grey),
            unselectedItemColor: Palette.grey,
            currentIndex: selectedIndex,
            onTap: onItemTapped,
            items: const [
              BottomNavigationBarItem(
                // icon: Icon(Icons.login),
                icon: ImageIcon(AssetImage('assets/icons/ic_nav_home.png')),
                label: Strings.home,
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage('assets/icons/ic_nav_banking.png')),
                label: Strings.bank,
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage('assets/icons/ic_nav_recent.png')),
                label: Strings.scanAndPay,
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage('assets/icons/ic_nav_recent.png')),
                label: Strings.recent,
              ),
              BottomNavigationBarItem(
                icon:
                    ImageIcon(AssetImage('assets/icons/ic_nav_favourite.png')),
                label: Strings.more,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget sideNavListView() {
    return ListView.builder(
      itemCount: 7,
      scrollDirection: Axis.vertical,
      itemBuilder: (context,index)=>Container(
        height: 50,
        width: double.infinity,

      ),
    );
  }
}

void loadUser() async {
  OAuth? oAuth = await SharedPreferenceManager.getOAuth();
  print("oauth Obj");
  print(jsonEncode(oAuth));
}

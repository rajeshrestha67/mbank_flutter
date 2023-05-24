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
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const <Widget>[
                Text('This is the Drawer'),
              ],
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
}

void loadUser() async {
  OAuth? oAuth = await SharedPreferenceManager.getOAuth();
  print("oauth Obj");
  print(jsonEncode(oAuth));
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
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
  Widget build(BuildContext context) {
    final screens = [
      const HomeView(),
      const BankView(),
      const ScanAndPayView(),
      const RecentView(),
      const More()
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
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
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.camera),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        // color: Theme.of(context).primaryColor.withAlpha(255),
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
              icon: Icon(Icons.login),
              label: Strings.home,
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.login), label: Strings.bank),
            BottomNavigationBarItem(
                icon: Icon(Icons.login), label: Strings.scanAndPay),
            BottomNavigationBarItem(
                icon: Icon(Icons.login), label: Strings.recent),
            BottomNavigationBarItem(
                icon: Icon(Icons.login), label: Strings.more),
          ],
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

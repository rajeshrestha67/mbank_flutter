import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuth.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/dashboard/bank/BankView.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/HomeView.dart';
import 'package:mbank_app_flutter/ui/dashboard/more/MoreView.dart';
import 'package:mbank_app_flutter/ui/dashboard/recent/RecentView.dart';
import 'package:mbank_app_flutter/ui/dashboard/scanAndPay/ScanAndpayView.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent-tab-view.dart';

import '../biometricSetup/BiometricSetupPromptDialog.dart';
import '../profileDetails/ProfileDetailsView.dart';
import '../qrScan/QrScannerView.dart';
import 'bank/model/BankingDetails.dart';

List<BankingDetails> details = [
  BankingDetails(image: 'assets/icons/ic_nav_home.png', name: Strings.home),
  BankingDetails(
      image: 'assets/icons/ic_fingerprint.png',
      name: Strings.enableDisableFingerPrint),
  BankingDetails(
      image: 'assets/icons/ic_add_beneficiary.png',
      name: Strings.addBeneficiary),
  BankingDetails(
      image: 'assets/icons/ic_transaction_history.png',
      name: Strings.transactionHistory),
  BankingDetails(image: 'assets/icons/ic_setting.png', name: Strings.setting),
  BankingDetails(
      image: 'assets/icons/ic_contact_bank.png', name: Strings.contactUs),
  BankingDetails(
      image: 'assets/icons/ic_contact_mbank.png', name: Strings.contactmBank),
  BankingDetails(image: 'assets/icons/ic_download.png', name: Strings.download),
  BankingDetails(image: 'assets/icons/ic_more.png', name: Strings.more),
];

class Dashboard extends StatefulWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final LocalAuthentication _localAuth = LocalAuthentication();

  int selectedIndex = 0;
  int counter = 0;
  String saveMpin = '';

  final PersistentTabController _controller =
      PersistentTabController(initialIndex: 0);

  @override
  void initState() {
    super.initState();
    //loadUser();
    biometricEnableDialog();
  }

  void showBiometricSetupDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const BiometricSetupPromptDialog();
      },
    );
  }

  void biometricEnableDialog() async {
    bool isShowFingerprintDialog =
        await SharedPreferenceManager.getShowBioMetricFingerPrintDialog();
    if (isShowFingerprintDialog) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showBiometricSetupDialog(context);
      });
    }
  }

  void checkFingerprintCompatibility() async {
    final bool canAuthenticateWithBiometrics =
        await _localAuth.canCheckBiometrics;
    final bool canAuthenticate =
        canAuthenticateWithBiometrics || await _localAuth.isDeviceSupported();

    bool isCompatible = canAuthenticate;
    if (!isCompatible) {
      // Biometric authentication is not available
      // Show appropriate message or take necessary action
    } else {
      List<BiometricType> availableBiometrics =
          await _localAuth.getAvailableBiometrics();
      if (availableBiometrics.isEmpty) {
        // No biometrics (including fingerprints) are enrolled by the user
      } else {
        showBiometricSetupDialog(context);
      }
    }
  }

  // void mPinReceived(String data) {
  //   setState(() {
  //     saveMpin = data;
  //     print('sucessfull mpin $saveMpin');
  //   });
  // }

  List<Widget> buildScreens() {
    return [
      const HomeView(),
      const BankView(),
      const ScanAndPayView(),
      const RecentView(),
      const More()
    ];
  }

  @override
  Widget build(BuildContext context) {
    return bottomNavBarStyle1(context);
  }

  Widget bottomNavBarStyle1(BuildContext context) {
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
          child: sideNavBarView(),
        ),
        body: IndexedStack(
          index: selectedIndex,
          children: buildScreens(),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingActionButton(
          backgroundColor: Palette.primaryColor,
          onPressed: () {
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (context) => QrScannerView()));
          },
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

  Widget bottomNavBarStyle2(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          extendBody: true,
          drawer: Drawer(
            child: sideNavBarView(),
          ),
          body: PersistentTabView(
            context,
            controller: _controller,
            screens: buildScreens(),
            items: _navBarsItems(),
            confineInSafeArea: true,
            backgroundColor: Colors.white,
            // Default is Colors.white.
            handleAndroidBackButtonPress: true,
            // Default is true.
            resizeToAvoidBottomInset: true,
            // This needs to be true if you want to move up the screen when keyboard appears. Default is true.
            stateManagement: true,
            // Default is true.
            hideNavigationBarWhenKeyboardShows: true,
            // Recommended to set 'resizeToAvoidBottomInset' as true while using this argument. Default is true.
            decoration: NavBarDecoration(
              borderRadius: BorderRadius.circular(10.0),
              colorBehindNavBar: Colors.white,
            ),
            popAllScreensOnTapOfSelectedTab: true,
            popActionScreens: PopActionScreensType.all,
            itemAnimationProperties: ItemAnimationProperties(
              // Navigation Bar's items animation properties.
              duration: Duration(milliseconds: 200),
              curve: Curves.ease,
            ),
            screenTransitionAnimation: ScreenTransitionAnimation(
              // Screen transition animation on change of selected tab.
              animateTabTransition: true,
              curve: Curves.ease,
              duration: Duration(milliseconds: 200),
            ),
            navBarStyle: NavBarStyle
                .style6, // Choose the nav bar style with this property.
          )),
    );
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const ImageIcon(AssetImage('assets/icons/ic_nav_home.png')),
        title: (Strings.home),
        activeColorPrimary: Palette.primaryColor,
        inactiveColorPrimary: Palette.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const ImageIcon(AssetImage('assets/icons/ic_nav_banking.png')),
        title: (Strings.bank),
        activeColorPrimary: Palette.primaryColor,
        inactiveColorPrimary: Palette.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const ImageIcon(AssetImage('assets/icons/ic_scan_and_pay.png')),
        title: (Strings.scanAndPay),
        activeColorPrimary: Palette.primaryColor,
        inactiveColorPrimary: Palette.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const ImageIcon(AssetImage('assets/icons/ic_nav_recent.png')),
        title: (Strings.recent),
        activeColorPrimary: Palette.primaryColor,
        inactiveColorPrimary: Palette.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const ImageIcon(AssetImage('assets/icons/ic_nav_favourite.png')),
        title: (Strings.more),
        activeColorPrimary: Palette.primaryColor,
        inactiveColorPrimary: Palette.grey,
      ),
    ];
  }

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget sideNavBarView() {
    return Expanded(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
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
                              GestureDetector(
                                onTap: () {},
                                child: const Text(
                                  'Hello, Barkha',
                                  style: TextStyle(
                                      color: Palette.textColor,
                                      fontSize: 15,
                                      fontFamily: Strings.fontFamily,
                                      fontWeight: FontWeight.normal),
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                '9861155515',
                                style: TextStyle(color: Palette.textColor,
                                  fontFamily: Strings.fontFamily,
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const ProfileDetailsView(
                                                titleName: Strings.profile,
                                              )));
                                },
                                child: Container(
                                  height: 30,
                                  width: 100,
                                  decoration: const BoxDecoration(
                                      color: Palette.primaryColor,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(8.0))),
                                  child: Center(
                                      child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Text(
                                        'View Profile',
                                        style: TextStyle(
                                          color: Palette.white,
                                          fontFamily: Strings.fontFamily,

                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_right,
                                        color: Palette.white,
                                      ),
                                    ],
                                  )),
                                ),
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
                                  fontFamily: Strings.fontFamily,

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
                                  fontFamily: Strings.fontFamily,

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
            const SizedBox(
              height: 5,
            ),
            Center(
              child: Container(
                height: 45,
                margin: const EdgeInsets.only(
                    top: 5.0, left: 55.0, right: 55.0, bottom: 5.0),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  border: Border.all(
                    color: Palette.primaryColor,
                    width: 2,
                  ),
                ),
                child: const Center(
                    child: Text(
                  Strings.logout,
                  style: TextStyle(
                      color: Palette.primaryColor,
                      fontSize: 15,
                      fontFamily: Strings.fontFamily,

                      fontWeight: FontWeight.normal),
                )),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 40.0),
              child: Center(
                child: Text(
                  Strings.appVersion + "-6.0.2",
                  style: TextStyle(
                      color: Palette.textColor,
                      fontSize: 12,
                      fontFamily: Strings.fontFamily,

                      fontWeight: FontWeight.normal),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget sideNavListView() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: details.length,
          shrinkWrap: true,
          itemBuilder: (context, index) => ListTile(
                leading: Image.asset(details[index].image,
                    fit: BoxFit.cover,
                    width: 24,
                    height: 24,
                    color: Palette.primaryColor),
                title: Text(
                  details[index].name,
                  style: const TextStyle(
                      color: Palette.textColor,
                      fontSize: 14,
                      fontFamily: Strings.fontFamily,

                      fontWeight: FontWeight.normal),
                ),
              )),
    );
  }
}

void loadUser() async {
  OAuth? oAuth = await SharedPreferenceManager.getOAuth();
  print("oauth Obj");
  print(jsonEncode(oAuth));
}

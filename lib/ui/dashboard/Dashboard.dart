import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuth.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/MoreServices/biometricSetup/BiometricSetupPromptDialog.dart';
import 'package:mbank_app_flutter/ui/dashboard/bank/BankView.dart';
import 'package:mbank_app_flutter/ui/dashboard/more/MoreView.dart';
import 'package:mbank_app_flutter/ui/dashboard/recent/RecentView.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../qrScan/QrScannerView.dart';
import 'bank/model/BankingDetails.dart';
import 'home/HomeView.dart';



class Dashboard extends StatefulWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final LocalAuthentication _localAuth = LocalAuthentication();

  late List<BankingDetails> details;

  void initializeBankingDetails() {
    // Ensure that context is available before accessing AppLocalizations
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        details = [
          BankingDetails(image: 'assets/icons/ic_nav_home.png', name: AppLocalizations.of(context)!.home),
          BankingDetails(
              image: 'assets/icons/ic_fingerprint.png',
              name: AppLocalizations.of(context)!.enableDisableFingerPrint),
          BankingDetails(
              image: 'assets/icons/ic_add_beneficiary.png',
              name: AppLocalizations.of(context)!.addBeneficiary),
          BankingDetails(
              image: 'assets/icons/ic_transaction_history.png',
              name: AppLocalizations.of(context)!.transactionHistory),
          BankingDetails(image: 'assets/icons/ic_setting.png', name: AppLocalizations.of(context)!.setting),
          BankingDetails(
              image: 'assets/icons/ic_contact_bank.png', name: AppLocalizations.of(context)!.contactUs),
          BankingDetails(
              image: 'assets/icons/ic_contact_mbank.png', name: AppLocalizations.of(context)!.contactmBank),
          BankingDetails(image: 'assets/icons/ic_download.png', name: AppLocalizations.of(context)!.download),
          BankingDetails(image: 'assets/icons/ic_more.png', name: AppLocalizations.of(context)!.more),
        ];
      });
    });
  }

  int selectedIndex = 0;
  int counter = 0;
  String saveMpin = '';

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

  List<Widget> buildScreens() {
    return [
      const HomeView(),
      // const BankView(),
      // // const ScanAndPayView(),
      // const RecentView(),
      // const More()
      selectedIndex == 1 ? const BankView() : const SizedBox(),
      selectedIndex == 2 ? const RecentView() : const SizedBox(),
      selectedIndex == 3 ? const More() : const SizedBox(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return bottomNavBarStyle1(context);
  }

  Widget bottomNavBarStyle1(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Scaffold(
          extendBody: true,
          body:IndexedStack(
            index: selectedIndex,
            children: buildScreens(),
          ),
          // IndexedStack(
          //   index: selectedIndex,
          //   children: buildScreens(),
          // ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          floatingActionButton: FloatingActionButton(
            backgroundColor: Palette.primaryColor,
            onPressed: () {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (context) => const QrScannerView()));
            },
            child: const Icon(Icons.qr_code_scanner),
          ),
          bottomNavigationBar: BottomAppBar(
            shape: const CircularNotchedRectangle(),
            color: Palette.white.withAlpha(255),
            height: 85,
            // color: Theme.of(context).bottomAppBarTheme.color,
            elevation: 0,
            child: BottomNavigationBar(
              elevation: 0,
              // backgroundColor: Theme.of(context).primaryColor.withAlpha(0),
              backgroundColor: Palette.white.withAlpha(0),
              // backgroundColor: Colors.white,
              type: BottomNavigationBarType.fixed,
              selectedIconTheme: IconThemeData(color: Palette.primaryColor),
              selectedItemColor: Palette.primaryColor,
              unselectedIconTheme: const IconThemeData(color: Palette.grey),
              unselectedItemColor: Palette.grey,
              currentIndex: selectedIndex,
              onTap: onItemTapped,
              iconSize: 25,
              items: [
                BottomNavigationBarItem(
                  // icon: Icon(Icons.login),
                  icon: const ImageIcon(AssetImage('assets/icons/ic_nav_home.png')),
                  label: AppLocalizations.of(context)!.home,
                ),
                BottomNavigationBarItem(
                  icon: const ImageIcon(AssetImage('assets/icons/ic_nav_banking.png')),
                  label: AppLocalizations.of(context)!.bank,
                ),
                BottomNavigationBarItem(
                  icon: const ImageIcon(AssetImage('assets/icons/ic_nav_recent.png')),
                  label: AppLocalizations.of(context)!.recent,
                ),
                BottomNavigationBarItem(
                  icon: const ImageIcon(AssetImage('assets/icons/ic_more.png')),
                  label: AppLocalizations.of(context)!.more,
                ),
              ],
            ),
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

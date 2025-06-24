import 'dart:convert';

import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuth.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceManager {
  static const String isWalkthroughShown = "isWalkthroughShown";
  static const String isPreferencesShown = "isPreferencesShown";
  static const String isFingerprintEnroll = "isFingerprintEnroll";
  static const String fingerPrintDialog = "finger_print_dialog";
  static const String expandableLayout = "finger_print_dialog";
  static const String deviceID = "device_Id";
  static const String userNumber = "userNumber";
  static const String fingerPrintEnablePaymentClicked = "finger_print_enable_payment_clicked";

  static const String showBioMetricFingerPrintDialog = "show_bio_metric_finger_print_dialog";
  static const String fingerPrintEnableLoginClicked = "finger_print_enable_login_clicked";
  static const String oauth = "oauth";
  static const String pin = "pin";
  static const String mPin = "mpin";
  static const String customerDetails_key = "customerDetails";
  static const String isLoadFundConnectIPS = "isLoadFundConnectIPS";
  static const String bankingServices = "bankingServices";

  static Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  static Future<void> clear() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
  }

  static getBoolValue(String key, bool defaultValue) async {
    return (await prefs).getBool(key) ?? defaultValue;
  }

  static setWalkthroughShown(bool status) async {
    (await prefs).setBool(isWalkthroughShown, status);
  }

  static getWalkthroughShown() async {
    return (await prefs).getBool(isWalkthroughShown) ?? false;
  }

  static setPreferencesShown(bool status) async {
    (await prefs).setBool(isPreferencesShown, status);
  }

  static getPreferencesShown() async {
    return (await prefs).getBool(isPreferencesShown) ?? false;
  }

  static setFingerPrintFirstView(bool status) async {
    (await prefs).setBool(isFingerprintEnroll, status);
  }

  static getFingerPrintFirstView() async {
    return (await prefs).getBool(isFingerprintEnroll) ?? false;
  }

  //FingerPrintDialogAtFirstLogin
  static setFingerPrintDialog(bool oneTime) async {
    (await prefs).setBool(fingerPrintDialog, oneTime);
  }

  static getFingerPrintDialog() async {
    return (await prefs).getBool(fingerPrintDialog) ?? false;
  }

  //FingerPrintDialogAtFirstLogin

//FingerPrintEnableForPayment
  static getFingerPrintPaymentEnableClicked() async {
    return (await prefs).getBool(fingerPrintEnablePaymentClicked) ?? false;
  }

  static setFingerPrintPaymentEnableClicked(bool isPaymentChecked) async {
    (await prefs).setBool(fingerPrintEnablePaymentClicked, isPaymentChecked);
  }

  //FingerPrintEnableForPayment

  static getShowBioMetricFingerPrintDialog() async {
    return (await prefs).getBool(showBioMetricFingerPrintDialog) ?? true;
  }

  static setShowBioMetricFingerPrintDialog(bool fingerPrintDialog) async {
    (await prefs).setBool(showBioMetricFingerPrintDialog, fingerPrintDialog);
  }

  // static getWalkthroughShown() async => await getBoolValue(isWalkthroughShown, false);

//setGetMpinForFingerprint
  static setMpinForEnableBiometric(String mPin) async {
    return (await prefs).setString(pin, mPin);
  }

  static getMpinForEnableBiometric() async {
    return (await prefs).getString(pin) ?? "";
  }

  //setMpinForFingerprint

  //setMpinString
  static Future<String> getMpin() async {
    return (await prefs).getString(mPin) ?? '';
  }

  static setMpin(String pin) async {
    (await prefs).setString(mPin, pin);
  }

  //Set Device ID
  static Future<String> getDeviceId() async {
    return (await prefs).getString(deviceID) ?? '';
  }

  static setDeviceId(String deviceId) async {
    (await prefs).setString(deviceID, deviceId);
  }

  //Set user Number
  static Future<String> getUserNumber() async {
    return (await prefs).getString(userNumber) ?? '';
  }

  static setUserNumber(String number) async {
    (await prefs).setString(userNumber, number);
  }

  //Set Connect Ips Load Fund
  static Future<bool> get getIsLoadFundConnectIPS async {
    return (await prefs).getBool(isLoadFundConnectIPS) ?? false;
  }

  static setIsLoadFundConnectIPS(bool connectIps) async {
    (await prefs).setBool(isLoadFundConnectIPS, connectIps);
  }

  //setMpinString

  //FingerPrintEnableForLogin

  static getFingerPrintLoginEnableClicked() async {
    return (await prefs).getBool(fingerPrintEnableLoginClicked) ?? false;
  }

  static setFingerPrintLoginEnableClicked(bool isLoginChecked) async {
    (await prefs).setBool(fingerPrintEnableLoginClicked, isLoginChecked);
  }

  //FingerPrintEnableForLogin

  static setOAuth(OAuth oAuth) async {
    (await prefs).setString(oauth, jsonEncode(oAuth));
  }

  static Future<OAuth?> getOAuth() async {
    String oAuthData = (await prefs).getString(oauth) ?? '';
    if (oAuthData.isNotEmpty) {
      Map json = jsonDecode(oAuthData);
      var oAuth = OAuth.fromJson(json);
      return oAuth;
    } else {
      return null;
    }
  }

  static setCustomerDetails(CustomerDetails customerDetails) async {
    (await prefs).setString(customerDetails_key, jsonEncode(customerDetails));
  }

  static Future<CustomerDetails?> getCustomerDetails() async {
    String customerDetailsData = (await prefs).getString(customerDetails_key) ?? '';
    if (customerDetailsData.isNotEmpty) {
      Map json = jsonDecode(customerDetailsData);
      var customerDetails = CustomerDetails.fromJson(json);
      return customerDetails;
    } else {
      return null;
    }
  }

  static setExpandableLayoutHideShowView(bool expandableLayoutView) async {
    (await prefs).setBool(expandableLayout, expandableLayoutView);
  }

  static getExpandableLayoutHideShowView() async {
    return (await prefs).getBool(expandableLayout) ?? false;
  }

  static setBankingService(List<BankingServiceDetails> services) async {
    // Convert the list of BankingServiceDetails to List<Map> and then to JSON
    final List<Map<String, dynamic>> serviceList = services.map((d) => d.toJson()).toList();
    (await prefs).setString(bankingServices, jsonEncode(serviceList));
  }

  static Future<List<BankingServiceDetails>> getBankingService() async {
    String services = (await prefs).getString(bankingServices) ?? '';
    if (services.isNotEmpty) {
      List<dynamic> decodedList = jsonDecode(services);
      return decodedList.map((item) => BankingServiceDetails.fromJson(item)).toList();
    } else {
      return [];
    }
  }
}

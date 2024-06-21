import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LocaleController extends GetxController {
  var locale = const Locale('en').obs;

  void toggleLocale() {
    if (locale.value == const Locale('en')) {
      locale.value = const Locale('ne');
    } else {
      locale.value = const Locale('en');
    }
    Get.updateLocale(locale.value);
  }
}

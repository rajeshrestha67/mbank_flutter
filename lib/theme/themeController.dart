import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ThemeController extends GetxController {
  var themeMode = ThemeMode.system.obs;

  void setLightMode() {
    themeMode.value = ThemeMode.light;
  }

  void setDarkMode() {
    themeMode.value = ThemeMode.dark;
  }

  void setSystemMode() {
    themeMode.value = ThemeMode.system;
  }
}

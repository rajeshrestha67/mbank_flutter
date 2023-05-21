import 'package:flutter/material.dart';

enum EndPoints { items, details }

class FlavorConfig {
  String appTitle;
String clientId;
String clientSecret;
  ThemeData theme;

  FlavorConfig({
    required this.appTitle,
    required this.clientId,
    required this.clientSecret,
    required this.theme,
  }){
    this.theme = ThemeData.light();
  }
}

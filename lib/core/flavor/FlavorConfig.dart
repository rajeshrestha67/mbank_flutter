import 'package:flutter/material.dart';

enum EndPoints { items, details }

class FlavorConfig {
  String clientId;
  String clientSecret;
  String baseUrl;
  String assetDir;
  String copyrightName;
  String appName;
  Color primaryColor;
  Color secondaryColor;
  Color accentColor;

  FlavorConfig({
    required this.clientId,
    required this.clientSecret,
    required this.baseUrl,
    required this.assetDir,
    required this.copyrightName,
    required this.appName,
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
  });
}

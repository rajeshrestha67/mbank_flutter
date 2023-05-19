import 'package:flutter/material.dart';

enum EndPoints { items, details }

class FlavorConfig {
  String appTitle;
  //Map<EndPoints, String> apiEndPoints;
 // String imageLocation;
  ThemeData theme;

  FlavorConfig({
    required this.appTitle,
    //required this.apiEndPoints,
    //required this.imageLocation,
    required this.theme,
  }){
    this.theme = ThemeData.light();
  }
}

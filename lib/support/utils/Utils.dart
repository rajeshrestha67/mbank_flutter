import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mbank_app_flutter/ui/dashboard/Dashboard.dart';
import 'package:http/http.dart' as http;

class Utils {
  void goToDashboard(BuildContext context) {
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (BuildContext context) => const Dashboard()),
        (Route<dynamic> route) => false);
  }
/*
  Future<bool> disableBackButtonClick() async {
    return false; //<-- SEE HERE
  }*/


  Future<http.MultipartFile> createMultiPartFromFile(String path, String field) async {
    File file = File(path);
    String fileName = file.path.split('/').last;
    http.MultipartFile multipartFile = http.MultipartFile.fromBytes(
      field,
      await file.readAsBytes(),
      filename: fileName,
    );
    return multipartFile;
  }

  //PlatformHelper
  static bool get isIOS => Platform.isIOS;
  static bool get isAndroid => Platform.isAndroid;
}

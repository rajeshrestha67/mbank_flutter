import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mbank_app_flutter/ui/dashboard/Dashboard.dart';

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
}

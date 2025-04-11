import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesNationalityResponse.dart';

class PassengerDetailPojo {
  final int index;
  final String passengerType;

  String? title;
  AirlinesNationalityDetails? nationality;
  String? fullName;
  String? remarks;

  final TextEditingController fullNameController = TextEditingController();
  final GlobalKey<FormFieldState> fullNameKey = GlobalKey<FormFieldState>();

  final TextEditingController remarksController = TextEditingController();
  final GlobalKey<FormFieldState> remarksKey = GlobalKey<FormFieldState>();

  PassengerDetailPojo({
    required this.index,
    required this.passengerType,
    this.title,
    this.nationality,
    this.fullName,
    this.remarks,
  });

  Map<String, dynamic> toJson() => {
        "firstName": getFirstName(fullName),
        "lastName": getLastName(fullName!),
        "nationality": nationality?.nationalityCode ?? "",
        "paxRemarks": remarks,
        "paxType": passengerType,
        "title": title,
        "gender": getGender(title),
      };

  String getFirstName(String? fullName) {
    if (fullName != null) {
      List<String> parts = fullName.trim().split(RegExp(r'\s+'));
      String firstMiddle = parts.length > 1 ? parts.sublist(0, parts.length - 1).join(" ") : parts[0];
      //String lastName = parts.length > 1 ? parts.last : "";
      return firstMiddle;
    } else {
      return "";
    }
  }

  String getLastName(String? fullName) {
    if (fullName != null) {
      List<String> parts = fullName.trim().split(RegExp(r'\s+'));

      //String firstMiddle = parts.length > 1 ? parts.sublist(0, parts.length - 1).join(" ") : parts[0];
      String lastName = parts.length > 1 ? parts.last : "";
      return lastName;
    } else {
      return "";
    }
  }

  String getGender(String? title) {
    if (title != null) {
      if (title.toLowerCase() == "Mr.".toLowerCase()) {
        return "M";
      } else {
        return "F";
      }
    } else {
      return "M"; //default as male
    }
  }
}

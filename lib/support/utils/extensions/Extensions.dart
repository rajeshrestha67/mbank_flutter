import 'dart:math';

import 'package:flutter/material.dart';

extension extString on String {
  bool get isValidEmail {
    // final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    /* final emailRegExp = RegExp('[a-z0-9]+@[a-z]+\.[a-z]{2,3}');
    return emailRegExp.hasMatch(this);*/
    return this.length == 5;
  }
  bool get isEmailValid {
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return regex.hasMatch(this);
  }
  bool get isValidName {
    final nameRegExp = new RegExp(r"^\s*([A-Za-z]{1,}([\.,] |[-']| ))+[A-Za-z]+\.?\s*$");
    return nameRegExp.hasMatch(this);
  }

  bool get isValidPassword {
    final passwordRegExp = RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\><*~]).{8,}/pre>');
    return passwordRegExp.hasMatch(this);
  }

  bool get isNotNull {
    return this != null;
  }

  bool get isValidPhone {
    final phoneRegExp = RegExp(r"^\+?0[0-9]{10}$");
    return phoneRegExp.hasMatch(this);
  }

  String generateUuid() {
    final Random random = Random.secure();

    String fourHexDigits() => random.nextInt(0x10000).toRadixString(16).padLeft(4, '0');

    return '${fourHexDigits()}${fourHexDigits()}-' // 8 hex digits
        '${fourHexDigits()}-' // 4 hex digits
        '4${fourHexDigits().substring(1)}-' // 4 hex digits, starting with '4' for UUID version 4
        '${['8', '9', 'a', 'b'][random.nextInt(4)]}${fourHexDigits().substring(1)}-' // variant bits
        '${fourHexDigits()}${fourHexDigits()}${fourHexDigits()}'; // 12 hex digits
  }

  String getLetterInitials() {
    final trimmed = trim();
    if (trimmed.isEmpty) return "";

    List<String> nameParts = trimmed.split(" ").where((part) => part.isNotEmpty).toList();
    if (nameParts.isEmpty) return "";

    if (nameParts.length == 1) {
      return nameParts[0][0].toUpperCase();
    }

    return nameParts[0][0].toUpperCase() + nameParts.last[0].toUpperCase();
  }
}

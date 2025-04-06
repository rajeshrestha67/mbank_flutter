import 'package:flutter/material.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesNationalityResponse.dart';

class PassengerDetailPojo {
  final int index;
  final String passengerType;

  String? title;
  AirlinesNationalityDetails? nationality;
  String? fullName;

  final TextEditingController fullNameController = TextEditingController();
  final GlobalKey<FormFieldState> fullNameKey = GlobalKey<FormFieldState>();

  PassengerDetailPojo({
    required this.index,
    required this.passengerType,
    this.title,
    this.nationality,
    this.fullName,
  });
}

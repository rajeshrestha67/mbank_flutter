import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/model/InsuranceGeneric/InsuranceGenericDetails.dart';

class InsurancePojo{
  Services? service;
  String? userName;
  InsuranceGenericDetails? insuranceGenericDetails;
  String? dob;
  Map<String, String>? hashResponse;
  String? serviceCategoryId;
  InsurancePojo({
    this.service,
    this.userName,
    this.insuranceGenericDetails,
    this.dob,
    this.hashResponse,
    this.serviceCategoryId
  });
}
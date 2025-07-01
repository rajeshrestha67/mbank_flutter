import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackagesDetails.dart';

class InternetGenericPojo{
  Services? service;
  String? userName;
  String? customerId;
  InternetGenericPackagesDetails? internetGenericPackagesDetails;
  Map<String, String>? hashResponse;

  InternetGenericPojo({
    this.service,
    this.userName,
    this.customerId,
    this.internetGenericPackagesDetails,
    this.hashResponse,
  });
}
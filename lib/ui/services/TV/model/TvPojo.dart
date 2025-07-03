import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralResponseDetails.dart';

class TvPojo {
  Services? service;
  String? userName;
  String? customerId;
  InternetGeneralResponseDetails? internetGeneralPackagesDetails;

  Map<String, String>? hashResponse;

  TvPojo({
    this.service,
    this.userName,
    this.customerId,
    this.internetGeneralPackagesDetails,
    this.hashResponse,
  });
}
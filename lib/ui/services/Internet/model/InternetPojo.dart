import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/DishHomeInternetTv/DishHomeInternetDetails.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralResponseDetails.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackagesDetails.dart';

class InternetPojo{
  Services? service;
  String? userName;
  String? customerId;
  InternetGenericPackagesDetails? internetGenericPackagesDetails;
  InternetGeneralResponseDetails? internetGeneralPackagesDetails;
  DishHomeInternetDetails? dishHomeInternetDetails;
  CgInternetResponseDetails? cgInternetResponseDetails;
  Map<String, String>? hashResponse;
  String? serviceCategoryId;
  InternetPojo({
    this.service,
    this.userName,
    this.customerId,
    this.internetGenericPackagesDetails,
    this.internetGeneralPackagesDetails,
    this.dishHomeInternetDetails,
    this.cgInternetResponseDetails,
    this.hashResponse,
    this.serviceCategoryId
  });
}
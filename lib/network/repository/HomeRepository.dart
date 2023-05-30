import 'dart:ffi';

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/CustomerDetailResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiBaseHelper.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../support/exceptions/ExceptionManager.dart';
import '../apiResponse/CategoryResponse.dart';

class HomeRepository with ExceptionManager {
  ApiBaseHelper apiBaseHelper = ApiBaseHelper();

  HomeRepository();

  Future<CustomerDetailResponse?> getCustomerDetail(
      Map<String, dynamic> params) async {
    final response = await apiBaseHelper
        .get(ApiConstants.customerdetails, params)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    return CustomerDetailResponse.fromJson(response);
  }

  Future<BankingServiceResponse?> getBankingService() async {
    final response = await apiBaseHelper
        .get(ApiConstants.bankingServices + "/" + AppConstants.clientId, null)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    return BankingServiceResponse.fromJson(response);
  }

  Future<CategoryResponse?> getCategoryWiseService() async {
    Map<String, String> params = {'withService': 'true'};
    final response = await apiBaseHelper
        .get(ApiConstants.category, params)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    return CategoryResponse.fromJson(response);
  }
}

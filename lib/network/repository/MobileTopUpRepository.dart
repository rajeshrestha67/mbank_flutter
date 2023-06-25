import 'dart:ffi';

import 'package:mbank_app_flutter/network/base/NetworkService.dart';

import '../../support/exceptions/ExceptionManager.dart';
import '../ApiConstants.dart';
import '../apiResponse/TopUpResponse.dart';

class MobileTopUpRepository with ExceptionManager {
  NetworkService apiBaseHelper = NetworkService();

  MobileTopUpRepository();

  Future<TopUpResponse?> topUp(
      dynamic queryParamsArgs, dynamic bodyParams) async {
    final response = await apiBaseHelper
        .post(ApiConstants.topUp, queryParamsArgs, null)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    return TopUpResponse.fromJson(response);
  }
}

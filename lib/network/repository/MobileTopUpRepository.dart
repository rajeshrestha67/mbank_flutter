import 'dart:ffi';

import 'package:mbank_app_flutter/network/base/NetworkService.dart';


import '../ApiConstants.dart';
import '../apiResponse/TopUpResponse.dart';

class MobileTopUpRepository{
  NetworkService networkService = NetworkService();

  MobileTopUpRepository();

  Future<TopUpResponse?> topUp(
      dynamic queryParamsArgs, dynamic bodyParams) async {
    final response = await networkService
        .post(ApiConstants.topUp, queryParamsArgs, null);
    if (response == null) {
      return null;
    }
    return TopUpResponse.fromJson(response);
  }
}

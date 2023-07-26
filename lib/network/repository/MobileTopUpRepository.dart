import 'dart:ffi';

import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';

import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../apiResponse/TopUpResponse.dart';

class MobileTopUpRepository {
  NetworkService networkService = NetworkService();

  MobileTopUpRepository();

  Future<ApiResult<TopUpResponse>> topUp(
      dynamic queryParamsArgs, dynamic bodyParams) async {
    try {
      final response =
          await networkService.post(ApiConstants.topUp,queryParamsArgs, null,null);
      return ApiResult.success(data: TopUpResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

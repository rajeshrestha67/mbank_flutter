import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class LandlineTopUpRepository {
  NetworkService networkService = NetworkService();

  LandlineTopUpRepository();

  Future<ApiResult<DefaultResponse>> landlineTopUp(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.topUp, queryParamsArgs, null, null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
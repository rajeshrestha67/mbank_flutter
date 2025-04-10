import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class OtpVerificationRepository {
  NetworkService networkService = NetworkService();

  OtpVerificationRepository();

  Future<ApiResult<DefaultResponse>> feedBack(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.oAuthUrl, queryParamsArgs, null, null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
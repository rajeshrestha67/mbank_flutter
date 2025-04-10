import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class ForgotPasswordRepository {
  NetworkService networkService = NetworkService();

  ForgotPasswordRepository();

  Future<ApiResult<OtpRequestResponse>> requestOtp(Map<String, dynamic> params) async {
    try {
      final response = await networkService.post(ApiConstants.customerResetSend, params, null, null);
      return ApiResult.success(data: OtpRequestResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<OtpRequestResponse>> verifyOtp(Map<String, dynamic> params) async {
    try {
      final response = await networkService.post(ApiConstants.customerResetVerify, params, null, null);
      return ApiResult.success(data: OtpRequestResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<OtpRequestResponse>> setNewMPin(Map<String, dynamic> params) async {
    try {
      final response = await networkService.post(ApiConstants.customerResetSetPin, params, null, null);
      return ApiResult.success(data: OtpRequestResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }



}

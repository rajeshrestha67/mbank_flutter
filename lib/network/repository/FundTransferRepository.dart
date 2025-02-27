import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferPayResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferValidationResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';

import '../../support/exceptions/AppException.dart';
import '../base/ApiResult.dart';

class FundTransferRepository {
  NetworkService networkService = NetworkService();

  FundTransferRepository();

  Future<ApiResult<FundTransferValidationResponse>> isValid(dynamic queryParamsArgs) async {
    try {
      final response = await networkService.get(ApiConstants.accountValidation,queryParamsArgs, null);
      return ApiResult.success(data: FundTransferValidationResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<OtpRequestResponse>> isOtpRequired(
      dynamic queryParams) async {
    try {
      final response =
      await networkService.get(ApiConstants.otpRequest, queryParams, null);
      return ApiResult.success(data: OtpRequestResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }


  Future<ApiResult<FundTransferPayResponse>> fundTransferPayment(dynamic queryParamsArgs) async {
    try {
      final response = await networkService.post(ApiConstants.fundTransferPay, queryParamsArgs, null, null);
      return ApiResult.success(data: FundTransferPayResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

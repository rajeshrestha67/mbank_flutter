import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class BrokerPaymentRepository {
  final NetworkService networkService = NetworkService();

  BrokerPaymentRepository();

  Future<ApiResult<DefaultResponse>> bokerPayment(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          "${ApiConstants.brokerPayment}", queryParamsArgs, null, bodyParams);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> getBrokerServiceCharge(dynamic
  queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getBrokerCharge, queryParamsArgs, null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QrEtellerPaymentResponse.dart';

class QrPaymentRepository {
  final NetworkService networkService = NetworkService();

  QrPaymentRepository();

  Future<ApiResult<QrEtellerPaymentResponse>> qrETellerPayment(dynamic params, dynamic bodyParams) async {
    try {
      final response = await networkService.post(ApiConstants.qrPay, params, null, bodyParams);
      return ApiResult.success(data: QrEtellerPaymentResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }

  Future<ApiResult<OtpRequestResponse>> isOtpRequired(dynamic queryParams) async {
    try {
      final response = await networkService.get(ApiConstants.otpRequest, queryParams, null);
      return ApiResult.success(data: OtpRequestResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }

  Future<ApiResult<QPayMerchantDetailResponse>> getQPayMerchantDetails(dynamic params, dynamic bodyParams) async {
    try {
      final response = await networkService.post(ApiConstants.qPayPaymentMerchantDetails, params, null, bodyParams);
      return ApiResult.success(data: QPayMerchantDetailResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
  Future<ApiResult<DefaultResponse>> qPayMerchantPayment(dynamic params, dynamic bodyParams) async {
    try {
      final response = await networkService.post(ApiConstants.qPayPayment, params, null, bodyParams);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
}

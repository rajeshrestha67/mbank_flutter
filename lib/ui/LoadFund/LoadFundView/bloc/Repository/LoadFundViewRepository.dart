import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/Model/LoadFundDetailsResponse.dart';

class LoadFundViewRepository {
  NetworkService networkService = NetworkService();

  LoadFundViewRepository();

  Future<ApiResult<LoadFundDetailsResponse>> loadFundDetails(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getLoadFundDetails, null, null);
      return ApiResult.success(data: LoadFundDetailsResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Uri? constructLoadFundURL({
    required String amount,
    required String remarks,
    required String accountNo,
    required String bankCode,
    required String paymentType,
  }) {
    final baseUrl = AppConstants.baseUrl + ApiConstants.getLoadFundUrl; // Base
    // URL as
    // a string

    final endpoint = Uri.tryParse(baseUrl);
    if (endpoint == null) return null;

    final queryItems = {
      'amount': amount,
      'remarks': remarks,
      'accountNo': accountNo,
      'bankCode': bankCode,
      if (paymentType.isNotEmpty) 'payment_type': paymentType,
    };

    final newUrl = endpoint.replace(queryParameters: queryItems);
    return newUrl;
  }

  Future<ApiResult<DefaultResponse>> constructLoadFundUrlRequest({
    required String amount,
    required String remarks,
    required String accountNo,
    required String bankCode,
    required String paymentType,
  }) async {
    try {
      final url = constructLoadFundURL(
        amount: amount,
        remarks: remarks,
        accountNo: accountNo,
        bankCode: bankCode,
        paymentType: paymentType,
      );

      if (url == null) {
        return ApiResult.failure(error: AppException('Invalid URL'));
      }

      final response = await networkService.get(url.toString(), null, null);
      return ApiResult.success(
        data: DefaultResponse.fromJson(response),
      );
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

}
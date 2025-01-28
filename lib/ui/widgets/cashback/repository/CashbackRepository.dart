import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/CashbackApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class CashbackRepository {
  NetworkService networkService = NetworkService();

  CashbackRepository();

  Future<ApiResult<CashbackApiResponse>> getCashback(
      dynamic queryParams, dynamic bodyParams) async {
    try {
      final response =
          await networkService.get(ApiConstants.cashback, queryParams, null);
      return ApiResult.success(data: CashbackApiResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

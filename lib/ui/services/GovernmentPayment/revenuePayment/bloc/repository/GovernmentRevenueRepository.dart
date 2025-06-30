import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/model/GovernmentRevenueResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';

class GovernmentRevenueRepository {
  NetworkService networkService = NetworkService();

  GovernmentRevenueRepository();

  Future<ApiResult<GovernmentRevenueResponse>> fetchRevenueDetails(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.revenueDetails, params, null);
      return ApiResult.success(data: GovernmentRevenueResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> requestGovRevenuePayment(dynamic params, dynamic body) async {
    try {
      final response = await networkService.post(ApiConstants.govRevenuePayment, params, null,body);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

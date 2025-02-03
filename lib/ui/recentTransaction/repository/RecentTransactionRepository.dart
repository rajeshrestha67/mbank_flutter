import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class RecentTransactionRepository {
  NetworkService networkService = NetworkService();

  RecentTransactionRepository();

  Future<ApiResult<RecentTransactionApiResponse>> fetchRecentTransaction(
      dynamic queryParamsArgs) async {
    try {
      final response = await networkService.post(
          ApiConstants.recentTransaction, queryParamsArgs, null, null);
      return ApiResult.success(
          data: RecentTransactionApiResponse.fromJson(response));
    } on AppException catch (error) {
      return ApiResult.failure(error: error);
    }
  }
}

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class RecentTransactionRepository {
  NetworkService networkService = NetworkService();

  RecentTransactionRepository();
  Future<ApiResult<RecentTransactionApiResponse>> fetchRecentTransaction(dynamic queryParamsArgs) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.recentTransaction, queryParamsArgs, null);
      return ApiResult.success(data: RecentTransactionApiResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

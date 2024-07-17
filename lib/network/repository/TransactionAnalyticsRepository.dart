import 'package:mbank_app_flutter/network/apiResponse/TransactionAnalyticsResponse.dart';
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../base/ApiResult.dart';
import '../base/NetworkService.dart';

class TransactionAnalyticsRepository {
  NetworkService networkService = NetworkService();

  TransactionAnalyticsRepository();

  Future<ApiResult<TransactionAnalyticsResponse>> fetchTransactionAnalytics() async {
    try {
      final response =
      await networkService.get(ApiConstants.getsTransactionAnalytics, null, null);
      return ApiResult.success(data: TransactionAnalyticsResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

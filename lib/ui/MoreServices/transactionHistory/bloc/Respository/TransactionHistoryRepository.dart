
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponse.dart';

import '../../../../../support/exceptions/AppException.dart';
import '../../../../../network/ApiConstants.dart';
import '../../../../../network/base/ApiResult.dart';
import '../../../../../network/base/NetworkService.dart';

class TransactionHistoryRepository {

  NetworkService networkService=NetworkService();
  TransactionHistoryRepository();

  Future<ApiResult<TransactionHistoryResponse>> getTransactionHistory(dynamic queryParamsArgs) async {
    try {
      final response =
      await networkService.get(ApiConstants.transactionHistory, queryParamsArgs,null);
      return ApiResult.success(data: TransactionHistoryResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class BankListRepository {
  final NetworkService networkService = NetworkService();

  BankListRepository();

  Future<ApiResult<BankListApiResponse>> getBankList(
      dynamic queryParams) async {
    try {
      final response =
          await networkService.get(ApiConstants.bankList, queryParams, null);
      return ApiResult.success(data: BankListApiResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
}

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundBankListView/Model/LoadFundBankListResponse'
    '.dart';

class LoadFundBankListRepository {
  final NetworkService networkService = NetworkService();

  LoadFundBankListRepository();

  Future<ApiResult<LoadFundBankListResponse>> getLoadFundBankList(String type,
      dynamic queryParams,dynamic headers) async {
    try {
      final response =
      await networkService.get("${ApiConstants.loadFundBankList}/$type", queryParams, headers);
      return ApiResult.success(data: LoadFundBankListResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
}

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundBankListView/Model/LoadFundBankListResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListResponse.dart';

class ExpressBankTransferRepository {
  final NetworkService networkService = NetworkService();

  ExpressBankTransferRepository();

  Future<ApiResult<LoadFundBankListResponse>> getExpressBankTransferNpsValidation(String type,
      dynamic queryParams,dynamic headers) async {
    try {
      final response = await networkService.get(ApiConstants.getExpressBankTransferNpsValidation, queryParams, headers);
      return ApiResult.success(data: LoadFundBankListResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
  Future<ApiResult<ExpressBankTrasnsferBankListResponse>> getExpressNpsBankList(dynamic queryParams,dynamic headers) async {
    try {
      final response = await networkService.get(ApiConstants.getExpresBankTransferNpsBankList, queryParams, headers);
      return ApiResult.success(data: ExpressBankTrasnsferBankListResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }

}

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundBankListView/Model/LoadFundBankListResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/npsValidation/NpsValidationResponse.dart';

class ExpressBankTransferRepository {
  final NetworkService networkService = NetworkService();

  ExpressBankTransferRepository();

  Future<ApiResult<NpsValidationResponse>> getExpressBankTransferNpsValidation(dynamic queryParams,dynamic headers, dynamic bodyParams) async {
    try {
      final response = await networkService.post(ApiConstants.getExpressBankTransferNpsValidation, queryParams, headers, bodyParams);
      return ApiResult.success(data: NpsValidationResponse.fromJson(response));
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
  Future<ApiResult<DefaultResponse>> payExpressBankTransferNps(dynamic queryParams,dynamic headers, dynamic bodyParams) async {
    try {
      final response = await networkService.post(ApiConstants.payExpresBankTransferNps, queryParams, headers, bodyParams);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
}
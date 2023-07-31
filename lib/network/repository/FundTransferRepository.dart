import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferPayResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferValidationResponse.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';

import '../../support/exceptions/AppException.dart';
import '../apiResponse/RequestOtpResponse.dart';
import '../base/ApiResult.dart';

class FundTransferRepository{
  NetworkService networkService=NetworkService();
  FundTransferRepository();


  Future<ApiResult<FundTransferValidationResponse>> isValid(String accountNumber, String accountHolderName, int bankId, int branchId) async {

    try {
      final response =
      await networkService.get(buildApiUrl(destinationAccountNumber: accountNumber,destinationAccountName: accountHolderName,
      isCoop: false,destinationBankId: bankId,destinationBranchId: branchId),null,null);
      return ApiResult.success(data: FundTransferValidationResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  String buildApiUrl({
    String? destinationAccountNumber,
    String? destinationAccountName,
    bool? isCoop,
    int? destinationBankId,
    int? destinationBranchId,
  }) {
    if (destinationBankId != null && destinationBankId > 0) {
      return Uri.parse(ApiConstants.accountValidation).replace(
        queryParameters: {
          "destinationAccountNumber": destinationAccountNumber ?? "",
          "destinationAccountName": destinationAccountName ?? "",
          "coop": isCoop?.toString() ?? "",
          "destinationBankId": destinationBankId.toString() ?? "",
          "destinationBranchId": destinationBranchId.toString() ?? "",
        },
      ).toString();
    } else {
      // Handle the case where destinationBankId is either null or not greater than 0
      return "";
    }
  }

  // Future<ApiResult<RequestOtpResponse>> otpRequest() async {
  //
  //   try {
  //     final response =
  //     await networkService.get();
  //     return ApiResult.success(data: RequestOtpResponse.fromJson(response));
  //   } on AppException catch (e) {
  //     return ApiResult.failure(error: e);
  //   }
  // }
//
Future<ApiResult<FundTransferPayResponse>> fundTransferPayment(dynamic queryParamsArgs) async {
    try {
      final response =
      await networkService.post(ApiConstants.fundTransferPay, queryParamsArgs,null,null);
      return ApiResult.success(data: FundTransferPayResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }


}
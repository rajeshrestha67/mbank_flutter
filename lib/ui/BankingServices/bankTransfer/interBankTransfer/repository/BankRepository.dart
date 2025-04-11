import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/AccountValidationApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/InterBankTransferResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/IpsChargeResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class BankRepository {
  final NetworkService networkService = NetworkService();

  BankRepository();

//validation
// charge

//request otp
//payment

//transaction limit check // make generic UI and separate bloc and repository for this api

  Future<ApiResult<IpsChargeResponse>> getIpsCharge(dynamic bodyParams) async {
    try {
      final response = await networkService.post(
          ApiConstants.ipsCharge, bodyParams, null, null);
      return ApiResult.success(data: IpsChargeResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }

  Future<ApiResult<AccountValidationApiResponse>> validateAccount(
      dynamic queryParams) async {
    try {
      final response = await networkService.get(
          ApiConstants.accountValidation, queryParams, null);
      return ApiResult.success(
          data: AccountValidationApiResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }

  Future<ApiResult<OtpRequestResponse>> isOtpRequired(
      dynamic queryParams) async {
    try {
      final response =
          await networkService.get(ApiConstants.otpRequest, queryParams, null);
      return ApiResult.success(data: OtpRequestResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }

  Future<ApiResult<InterBankTransferResponse>> transfer(dynamic bodyParams) async {
    try {
      final response = await networkService.post(
          ApiConstants.ipsTransfer, bodyParams, null, null);
      return ApiResult.success(data: InterBankTransferResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
}

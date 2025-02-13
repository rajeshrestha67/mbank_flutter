import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/AccountValidationApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class BankRepository {
  final NetworkService networkService = NetworkService();

  BankRepository();

//validation

  //charge
//scheme
//customer detail otp
//request otp
//payment
//transaction limit check // make generic UI and separate bloc and repository for this api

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
}

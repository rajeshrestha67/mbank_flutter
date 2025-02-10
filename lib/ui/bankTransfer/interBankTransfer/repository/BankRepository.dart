import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class BankRepository {
  final NetworkService networkService = NetworkService();

  BankRepository();

  //charge
//scheme
//validation
//customer detail otp
//request otp
//payment
//transaction limit check // make generic UI and seperate bloc and repository for this api



 /* Future<ApiResult<BankListApiResponse>> getBankList(
      dynamic queryParams) async {
    try {
      final response =
      await networkService.get(ApiConstants.bankList, queryParams, null);
      return ApiResult.success(data: BankListApiResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }*/
}
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/LoadFundBankListView/Model/LoadFundBankListResponse.dart';

class KhanepaniPaymentRepository {
  final NetworkService networkService = NetworkService();

  KhanepaniPaymentRepository();

  Future<ApiResult<DefaultResponse>> khanepaniPayment(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.khanepaniPayment, queryParamsArgs, null, null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
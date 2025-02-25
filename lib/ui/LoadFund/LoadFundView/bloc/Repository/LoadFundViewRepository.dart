import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/LoadFund/LoadFundView/Model/LoadFundDetailsResponse.dart';

class LoadFundViewRepository {
  NetworkService networkService = NetworkService();

  LoadFundViewRepository();

  Future<ApiResult<LoadFundDetailsResponse>> loadFundDetails(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getLoadFundDetails, null, null);
      return ApiResult.success(data: LoadFundDetailsResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
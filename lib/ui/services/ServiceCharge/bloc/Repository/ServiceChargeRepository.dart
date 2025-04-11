import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/ServiceCharge/Model/ServiceChargeResponse.dart';

class ServiceChargeRepository {
  NetworkService networkService = NetworkService();

  ServiceChargeRepository();

  Future<ApiResult<ServiceChargeResponse>> getServiceCharge(dynamic
  queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getServiceCharge, queryParamsArgs, null);
      return ApiResult.success(data: ServiceChargeResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
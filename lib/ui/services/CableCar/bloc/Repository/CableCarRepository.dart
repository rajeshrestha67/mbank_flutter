import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponse.dart';

class CableCarRepository {
  NetworkService networkService = NetworkService();

  CableCarRepository();

  Future<ApiResult<CableCarResponse>> getCableCarDetails(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getCableCarDetails, queryParamsArgs, null);
      return ApiResult.success(data: CableCarResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> payCableCar(queryParamsArgs,dynamic headers ,dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.payCableCar, queryParamsArgs, headers,bodyParams);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
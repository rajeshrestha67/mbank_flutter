import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/ui/dataPack/model/DataPackPackageResponse.dart';
import 'package:mbank_app_flutter/ui/dataPack/model/DataPackPayResponse.dart';
import '../../../support/exceptions/AppException.dart';
import '../../../network/ApiConstants.dart';

class DataPackRepository {
  NetworkService networkService = NetworkService();

  DataPackRepository();

  Future<ApiResult<DataPackPackageResponse>> fetchDataPackPackage(Map<String, dynamic>? params) async {
    try {
      final response =
      await networkService.get(ApiConstants.dataPackPackage, params, null);
      return ApiResult.success(data: DataPackPackageResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DataPackPayResponse>> fetchDataPackPayDetails(Map<String, dynamic>? params, Map<String, dynamic>? bodyParams) async {
    try {
      final response =
      await networkService.post(ApiConstants.dataPackPay, params, null, bodyParams);
      return ApiResult.success(data: DataPackPayResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPackageResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';

class DataPackPackageRepository {
  NetworkService networkService = NetworkService();

  DataPackPackageRepository();

  Future<ApiResult<DataPackPackageResponse>> fetchDataPackPackage(Map<String, dynamic>? params) async {
    try {
      final response =
      await networkService.get(ApiConstants.dataPackPackage, params, null);
      return ApiResult.success(data: DataPackPackageResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

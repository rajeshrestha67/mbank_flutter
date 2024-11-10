import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPayResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';

class DataPackPayRepository {
  NetworkService networkService = NetworkService();

  DataPackPayRepository();

  Future<ApiResult<DataPackPayResponse>> fetchNcellDataPackPayDetails(Map<String, dynamic>? params, Map<String, dynamic>? bodyParams) async {
    try {
      final response =
      await networkService.post(ApiConstants.dataPackPay, params, null, bodyParams);
      return ApiResult.success(data: DataPackPayResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

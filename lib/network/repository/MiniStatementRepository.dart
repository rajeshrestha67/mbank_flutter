import 'package:mbank_app_flutter/network/apiResponse/MiniStatementResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';

class MiniStatementRepository {
  NetworkService networkService = NetworkService();

  MiniStatementRepository();

  Future<ApiResult<MiniStatementResponse>> fetchMiniStatement(  Map<String, dynamic> params) async {
    try {
      final response =
      await networkService.get(ApiConstants.miniStatement, params, null);
      return ApiResult.success(data: MiniStatementResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

import 'package:mbank_app_flutter/network/apiResponse/FullStatementResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';

class FullStatementRepository {
  NetworkService networkService = NetworkService();

  FullStatementRepository();

  Future<ApiResult<FullStatementResponse>> fetchFullStatement(  Map<String, dynamic> params) async {
    try {
      final response =
      await networkService.get(ApiConstants.fullStatement, params, null);
      return ApiResult.success(data: FullStatementResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

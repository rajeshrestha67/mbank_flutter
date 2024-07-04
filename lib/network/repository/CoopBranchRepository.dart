import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../apiResponse/CoopBranchResponse.dart';
import '../apiResponse/CoopContactResponse.dart';

class CoopBranchRepository {
  NetworkService networkService = NetworkService();

  CoopBranchRepository();

  Future<ApiResult<CoopBranchResponse>> fetchCoopBranchDetails() async {
    try {
      final params = <String, String>{
        'client': AppConstants.clientId,
      };
      final response =
      await networkService.get(ApiConstants.coopBranchDetails, params, null);
      return ApiResult.success(data: CoopBranchResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

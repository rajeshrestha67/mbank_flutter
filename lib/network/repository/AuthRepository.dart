import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

import '../apiResponse/OAuth.dart';
import '../base/NetworkService.dart';

class AuthRepository {
  NetworkService networkService = NetworkService();

  AuthRepository();

  Future<ApiResult<OAuth>> oAuth(dynamic paramsArgs) async {
    try {
      final response =
          await networkService.post(ApiConstants.oAuthUrl, paramsArgs,null, null);
      return ApiResult.success(data: OAuth.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

import 'package:mbank_app_flutter/network/ApiConstants.dart';

import '../../support/exceptions/ExceptionManager.dart';
import '../apiResponse/OAuth.dart';
import '../base/NetworkService.dart';

class AuthRepository with ExceptionManager {
  NetworkService apiBaseHelper = NetworkService();

  AuthRepository();

  Future<OAuth?> oAuth(dynamic paramsArgs) async {
    final response = await apiBaseHelper
        // .post(ApiConstants.oAuthUrl, paramsArgs)
        .post(ApiConstants.oAuthUrl, paramsArgs, null)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    return OAuth.fromJson(response);
  }
}

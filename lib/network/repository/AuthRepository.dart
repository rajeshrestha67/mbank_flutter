import 'package:mbank_app_flutter/network/ApiConstants.dart';

import '../../support/exceptions/ExceptionManager.dart';
import '../apiResponse/OAuthResponse.dart';
import '../base/ApiBaseHelper.dart';

class AuthRepository with ExceptionManager {
  ApiBaseHelper apiBaseHelper = ApiBaseHelper();

  AuthRepository();

  Future<OAuthResponse?> oAuth(dynamic paramsArgs) async {
    final response = await apiBaseHelper
        .post(ApiConstants.oAuthUrl, paramsArgs)
        .catchError(handleError);
    if(response == null){
      return null;
    }
    return OAuthResponse.fromJson(response);
  }
}

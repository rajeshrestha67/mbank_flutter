import 'package:mbank_app_flutter/network/ApiConstants.dart';

import '../../support/exceptions/ExceptionManager.dart';
import '../apiResponse/OAuth.dart';
import '../base/ApiBaseHelper.dart';

class AuthRepository with ExceptionManager {
  ApiBaseHelper apiBaseHelper = ApiBaseHelper();

  AuthRepository();

  Future<OAuth?> oAuth(dynamic paramsArgs) async {
    final response = await apiBaseHelper
        .post(ApiConstants.oAuthUrl, paramsArgs)
        .catchError(handleError);
    if(response == null){
      return null;
    }
    return OAuth.fromJson(response);
  }
}

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/UserApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiBaseHelper.dart';

import '../../support/exceptions/ExceptionManager.dart';

class HomeRepository with ExceptionManager {
  ApiBaseHelper apiBaseHelper = ApiBaseHelper();

  HomeRepository();

  Future<UserApiResponse?> getUserDetail() async {
    final response = await apiBaseHelper
        .get(ApiConstants.userProfile,null)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    return UserApiResponse.fromJson(response);
  }
}

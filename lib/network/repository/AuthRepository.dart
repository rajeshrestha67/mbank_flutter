import 'package:mbank_app_flutter/network/apiServices/AuthApiService.dart';

import '../apiResponse/OAuthResponse.dart';

class AuthRepository {
  final AuthApiService authApiService;

  AuthRepository({
    required this.authApiService});

  Future<OAuthResponse> oAuth(Map<String, String> paramsArgs) async =>
      authApiService.getOAuth(postParams: paramsArgs);
}

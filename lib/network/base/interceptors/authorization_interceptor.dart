import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

import '../../../support/utils/SharedPreferenceManager.dart';
import '../../apiResponse/OAuth.dart';

class AuthorizationInterceptor extends Interceptor {
  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.path != ApiConstants.oAuthUrl) {
      OAuth? oAuth = await SharedPreferenceManager.getOAuth();
      if (oAuth != null) {
        options.headers = {
          HttpHeaders.authorizationHeader: 'bearer ${oAuth.accessToken}',
        };
        AppLog.i("AuthorizationInterceptor", 'bearer ${oAuth.accessToken}');
      }
    }
    // options.headers['Content-type'] = 'application/json';
    // options.headers['Accept'] = 'application/json';
    super.onRequest(options, handler);
  }
}

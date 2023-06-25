import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../support/utils/extensions/AppLog.dart';

class LoggerInterceptor extends Interceptor {
  String tag = "";
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestPath = '${options.baseUrl}${options.path}';
    AppLog.i(tag,'${options.method} request => $requestPath');
    AppLog.i(tag,
        '${options.method} queryParameters => ${jsonEncode(options.queryParameters)}');
    AppLog.i(tag,'${options.method} data => ${jsonEncode(options.data)}');
    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLog.i(tag,'StatusCode: ${response.statusCode}, Data: ${response.data}');
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final requestPath = '${options.baseUrl}${options.path}';
    AppLog.e(tag,'${options.method} request => $requestPath');
    AppLog.e(tag,
        'Error: ${err.error}, Code : ${err.response?.statusCode} Message: ${err.response}');
    return super.onError(err, handler);
  }
}

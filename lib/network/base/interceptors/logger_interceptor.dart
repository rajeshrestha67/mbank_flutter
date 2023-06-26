import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class LoggerInterceptor extends Interceptor {
  String tag = "";
  Logger logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 75,
      colors: true,
      printEmojis: true,
      printTime: false,
    ),
  );
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestPath = '${options.baseUrl}${options.path}';
   logger.i(tag,'${options.method} request => $requestPath');
    logger.i(tag, '${options.method} queryParameters => ${jsonEncode(options.queryParameters)}');
    logger.i(tag,'${options.method} data => ${jsonEncode(options.data)}');
    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.i(tag,'StatusCode: ${response.statusCode}, Data: ${response.data}');
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final requestPath = '${options.baseUrl}${options.path}';
    logger.e(tag,'${options.method} request => $requestPath');
    logger.e(tag, 'Error: ${err.error}, Code : ${err.response?.statusCode} Message: ${err.response}');
    return super.onError(err, handler);
  }
}

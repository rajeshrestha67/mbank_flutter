// import 'dart:convert';
//
// import 'package:dio/dio.dart';
// import 'package:logger/logger.dart';
//
// class LoggerInterceptor extends Interceptor {
//   Logger logger = Logger(
//     printer: PrettyPrinter(
//       methodCount: 2,
//       errorMethodCount: 5,
//       lineLength: 120,
//       colors: true,
//       printEmojis: true,
//       printTime: false,
//     ),
//   );
//
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
//     final requestPath = '${options.baseUrl}${options.path}';
//     logger.i('${options.method} ==> $requestPath');
//     logger.i('queryParameters => ${jsonEncode(options.queryParameters)}');
//     logger.i('${options.method} data => ${jsonEncode(options.data)}');
//     return super.onRequest(options, handler);
//   }
//
//   @override
//   void onResponse(Response response, ResponseInterceptorHandler handler) {
//     logger.i(response.data);
//     return super.onResponse(response, handler);
//   }
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) {
//     final options = err.requestOptions;
//     final requestPath = '${options.baseUrl}${options.path}';
//     logger.e('${options.method} request => $requestPath');
//     logger.e(
//         'Error: ${err.error}, Code : ${err.response?.statusCode} Message: ${err.response}');
//     return super.onError(err, handler);
//   }
// }

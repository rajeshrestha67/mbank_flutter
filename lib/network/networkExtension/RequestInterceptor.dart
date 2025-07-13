import 'dart:async';
import 'package:http_interceptor/http_interceptor.dart';


class RequestInterceptor implements InterceptorContract {
  @override
  Future<BaseRequest> interceptRequest({required BaseRequest request}) async {
    try {
      if (request is Request) {
        // For regular Requests
        request.headers["Content-Type"] = "application/json";
      } else if (request is MultipartRequest) {
        // Handle MultipartRequest if needed
        request.headers["Content-Type"] = "multipart/form-data";
      }
    } catch (e) {
      print(e);
    }
    return request;
  }

  @override
  Future<BaseResponse> interceptResponse({required BaseResponse response}) async => response;

  @override
  Future<bool> shouldInterceptRequest() async {
    // Return true to intercept all requests
    return true;
  }

  @override
  Future<bool> shouldInterceptResponse() async {
    // Return true to intercept all responses
    return true;
  }
}
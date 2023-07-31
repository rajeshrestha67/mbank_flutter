import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/errorResponse/ResponseError.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

import '../errorResponse/OAuthError.dart';
import 'interceptors/authorization_interceptor.dart';
import 'interceptors/logger_interceptor.dart';

class NetworkService {
  final String tag = "NetworkService";
  static const int timeoutDuration = 120;
  late final Dio dioNetworkService;

  NetworkService()
      : dioNetworkService = Dio(
          BaseOptions(
            baseUrl: AppConstants.baseUrl,
            connectTimeout: const Duration(seconds: timeoutDuration),
            receiveTimeout: const Duration(seconds: timeoutDuration),
            responseType: ResponseType.json,
          ),
        )..interceptors.addAll([
            AuthorizationInterceptor(),
            LoggerInterceptor(),
          ]);

  Future<dynamic> get(String endpointUrl, Map<String, dynamic>? params,
      Map<String, dynamic>? headers) async {
    if (headers != null) {
      dioNetworkService.options.headers = headers;
    }
    try {
      final response =
          await dioNetworkService.get(endpointUrl, queryParameters: params,);
      return handleResponse(response);
    } on DioException catch (error) {
      String errorBody = "${error.response}";
      AppLog.e(tag, "error string; $errorBody");
      handleError(errorBody);
    } on Exception catch (error) {
      throw AppException(error);
    }
  }

  Future<dynamic> post(
    String endpointUrl,
    Map<String, dynamic>? params,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? bodyParams,
  ) async {
    if (headers != null) {
      dioNetworkService.options.headers = headers;
    }
    try {
      final response = await dioNetworkService.post(endpointUrl,
          queryParameters: params, data: bodyParams);
      return handleResponse(response);
    } on DioException catch (error) {
      String errorBody = "${error.response}";
      AppLog.e(tag, "error string; $errorBody");
      handleError(errorBody);
    } on Exception catch (error) {
      throw AppException(error);
    }
  }

  // Future<dynamic> post1(String endpointUrl, Map<String, String> params,
  //     Object? bodyParams) async {
  //   try {
  //     final response = await dioNetworkService.post(endpointUrl,
  //         queryParameters: params, data: bodyParams);
  //     return handleResponse(response);
  //   } on DioException catch (error) {
  //     String errorBody = "${error.response}";
  //     AppLog.e(tag, "error string; $errorBody");
  //     handleError(errorBody);
  //   } on Exception catch (error) {
  //     throw AppException(error);
  //   }
  // }

  dynamic handleResponse(Response response) {
    switch (response.statusCode) {
      case 200:
        return response.data;
      case 400:
        return handleError(response.data);
      case 401:
      case 403:
        throw UnauthorisedException(response.data.toString());
      case 500:
        throw InternalServerException(response.data.toString());
      default:
        throw FetchDataException(
            'Error occured while connecting with Server with StatusCode : ${response.statusCode}');
    }
  }

  String handleErrorResponse(String errorBody) {
    OAuthError? oAuthError;
    try {
      oAuthError = OAuthError.fromJson(jsonDecode(errorBody));
      AppLog.d("NetworkService", "parsed as oauth");
    } on Exception catch (e) {
      AppLog.d("NetworkService", "unable to parse OAuthError");
    }

    ResponseError? responseError;
    try {
      responseError = ResponseError.fromJson(jsonDecode(errorBody));
    } on Exception catch (e) {
      AppLog.d("NetworkService", "unable to parse Response error");
    }

    if (oAuthError != null) {
      return oAuthError.errorDescription;
    } else if (responseError != null) {
      if (responseError.message != null) {
        return responseError.message!;
      } else {
        return Strings.pleaseTryAgain;
      }
    } else {
      return Strings.pleaseTryAgain;
    }
  }

  handleError(String errorBody) {
    OAuthError? oAuthError;
    try {
      oAuthError = OAuthError.fromJson(jsonDecode(errorBody));
      AppLog.d("NetworkService", "parsed as oauth");
    } on Exception catch (e) {
      AppLog.d("NetworkService", "unable to parse OAuthError");
    }

    ResponseError? responseError;
    try {
      responseError = ResponseError.fromJson(jsonDecode(errorBody));
    } on Exception catch (e) {
      AppLog.d("NetworkService", "unable to parse Response error");
    }

    String errorMsg = "";
    if (oAuthError != null) {
      errorMsg = oAuthError.errorDescription;
    } else if (responseError != null) {
      if (responseError.message != null) {
        errorMsg = responseError.message!;
      } else {
        errorMsg = Strings.pleaseTryAgain;
      }
    } else {
      errorMsg = Strings.pleaseTryAgain;
    }

    //errorMsg = '{"error":"invalid_token","error_description":"Access token expired: 270f7b1e-072d-4703-aac5-f9c6b7879ffd"}';
    if (errorMsg.contains("Bad credentials")) {
      throw BadRequestException(errorMsg);
    } else if (errorMsg.contains("unauthorized device.")) {
      throw UnauthorisedException(errorMsg);
    } else if (errorMsg.contains("Access token expired") ||
        errorMsg.contains("Invalid access token") ||
        errorMsg.contains("invalid_token")) {
      throw AccessTokenExpiredException("Access token expired");
    } else {
      throw AppException(errorMsg);
    }
  }
}

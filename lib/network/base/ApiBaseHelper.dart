import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/errorResponse/ResponseError.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'dart:io';

import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

import '../errorResponse/OAuthError.dart';

class ApiBaseHelper {

  static const int timeoutDuration = 120;

  Uri getRequestUrl({
    required String endPointUrl,
    Map<String, String>? queryParameters,
  }) {
    if (queryParameters != null) {
      return Uri.parse('${AppConstants.baseUrl}$endPointUrl').replace(
        queryParameters: queryParameters,
      );
    } else {
      return Uri.parse('${AppConstants.baseUrl}$endPointUrl');
    }
  }

  //GET
  Future<dynamic> get(String endpointUrl, Map<String, String>? params) async {
    try {
      var requestUrl =
          getRequestUrl(endPointUrl: endpointUrl, queryParameters: params);
      //final response = await http.get(Uri.parse({ApiConstants.baseUrl} + endpointUrl));
      final response = await http
          .get(requestUrl)
          .timeout(const Duration(seconds: timeoutDuration));
      print(response);
      return handleResponse(response);
    } on SocketException {
      throw FetchDataException("No internet connection");
    } on TimeoutException {
      throw ApiTimeoutException("Time out");
    }
  }

  //POST
  Future<dynamic> post(
      String endpointUrl, Map<String, String> payloadObject) async {
    try {
      var uri = Uri.parse(AppConstants.baseUrl + endpointUrl);
      print("baseUrl: " + uri.toString());
      print("bddy: " + payloadObject.toString());
      var payload = json.encode(payloadObject);
      final response = await http
          .post(uri, body: payloadObject)
          .timeout(const Duration(seconds: timeoutDuration));
      print("code: " +
          response.statusCode.toString() +
          "\tresponse body: " +
          response.body);
      return handleResponse(response);
    } on SocketException {
      throw FetchDataException("No internet connection");
    } on TimeoutException {
      throw ApiTimeoutException("Time out");
    }
  }

  dynamic handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        var responseJson = json.decode(response.body.toString());
        //var responseJson1 = utf8.decode(response.bodyBytes);
        return responseJson;
      case 400:
        String errorMsg = handleErrorResponse(response.body);
        if (errorMsg.contains("Bad credentials")) {
          throw BadRequestException(errorMsg);
        } else if (response.body.contains("unauthorized device.")) {
          throw UnauthorisedException(errorMsg);
        } else {
          throw AppException(errorMsg);
        }
      case 401:
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occured while Communication with Server with StatusCode : ${response.statusCode}');
    }
  }
}

String handleErrorResponse(String errorBody) {
  OAuthError? oAuthError;
  try {
    oAuthError = OAuthError.fromJson(jsonDecode(errorBody));
    print("parsed as oauth");
  } on Exception catch (e) {
    print("unable to parse OAuthError");
  }

  ResponseError? responseError;
  try {
    responseError = ResponseError.fromJson(jsonDecode(errorBody));
  } on Exception catch (e) {
    print("unable to parse Response error");
  }

  if (oAuthError != null) {
    return oAuthError.errorDescription;
  } else if (responseError != null) {
    if (responseError.message != null) {
      return responseError.message!;
    } else {
      return "Error! Please try again";
    }
  } else {
    return "Error! Please try again";
  }
}

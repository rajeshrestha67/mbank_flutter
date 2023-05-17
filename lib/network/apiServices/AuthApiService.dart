import 'dart:convert';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/errorResponse/ResponseError.dart';
import 'package:mbank_app_flutter/network/errorResponse/OAuthError.dart';

import '../apiResponse/OAuthResponse.dart';

class AuthApiService {
  final Client _httpClient;

  AuthApiService({
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  Future<OAuthResponse> getOAuth({
    required Map<String, String> postParams,
  }) async {
    print("url: " + ApiConstants.oAuthUrl);
    print("params: " + jsonEncode(postParams));
    final response = await _httpClient.post(Uri.parse(ApiConstants.oAuthUrl),
        body: postParams);
    print("status: " +
        response.statusCode.toString() +
        "\t-->\tresponse : " +
        response.body);
    if (response.statusCode == 200) {
      if (response.body.isNotEmpty) {
        return OAuthResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception(["Empty body"]);
      }
    } else {
      OAuthError? oAuthError;
      try {
        oAuthError = OAuthError.fromJson(jsonDecode(response.body));
        print("parsed as oauth");
      } on Exception catch (e) {
        print("unable to parse OAuthError");
      }

      throw Exception(["Error On oAuth"]);
    }
  }
}

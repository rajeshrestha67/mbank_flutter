import 'dart:convert';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:mbank_app_flutter/network/errorResponse/ErrorResponse.dart';
import 'package:mbank_app_flutter/network/errorResponse/OAuthError.dart';

import '../apiResponse/OAuthResponse.dart';

class AuthApiService {
  final String clientId = "VBMRDWEVFV";
  final String clientSecret = "199204";

  final String baseUrl = "http://172.16.55.3:9091/";

  final String oAuth = "oauth/token";

  final Client _httpClient;

  AuthApiService({
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  Future<OAuthResponse> getOAuth({
    required Map<String, String> postParams,
  }) async {
    final response =
        await _httpClient.post(Uri.parse(baseUrl + oAuth), body: postParams);
    print("status: " +
        response.statusCode.toString() +
        "\nresponse : " +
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
        oAuthError = OAuthError.fromJson(response.body);
        print("parsed as oauth");
      } on Exception catch (e) {
        print(e);
      }
      throw Exception(["Error On oAuth"]);
    }
  }
}

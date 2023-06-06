import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';

class BankBannerApiService {
  final String clientId = "VBMRDWEVFV";
  final String clientSecret = "199204";

  final String baseUrl="https://www.mbank.com.np/";
  // final String baseUrl="http://172.16.55.3:9091/";
  final String banner="get/bannerimage";

  final Client _httpClient;

  BankBannerApiService({
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  Uri getUrl({
    required String endPoint,
    Map<String, String>? params,
  }) {
    final queryParams = <String, String>{"client": clientId};
    if (params != null) {
      queryParams.addAll(params);
    }
    return Uri.parse('$baseUrl/$endPoint').replace(
      queryParameters: queryParams,
    );
  }

  Future<BannerResponse> getBankBanner() async {
    Map<String, String> header = {"client": clientId};

    final response = await _httpClient.get(
        Uri.parse(baseUrl + banner),
        headers: header);

    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200) {
      if (response.body.isNotEmpty) {
        return BannerResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception(["empty body"]);
      }
    } else {
      throw Exception(["Error getting bank banner"]);
    }
  }
}

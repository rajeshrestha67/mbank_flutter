import 'dart:convert';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

class ApiFactory {
  Uri getUrl({
    required String url,
    Map<String, String>? params,
  }) {
    final queryParams = <String, String>{'client': AppConstants.clientId};

    if (params != null) {
      queryParams.addAll(params);
    }

    return Uri.parse(url)
        .replace(queryParameters: queryParams);
  }

  Future<BannerResponse> getBanner() async {
    //String url = ApiConstants.baseUrl + ApiConstants.bannerImage;
    //final response = await get(Uri.parse(url));
    final response = await get(getUrl(url: ApiConstants.bannerImage));
    print("response: $response");
    if (response.statusCode == 200) {
      return bannerResponseFromJson(response.body);
    } else {
      //handle error
      throw Exception(response.reasonPhrase);
    }
  }
}

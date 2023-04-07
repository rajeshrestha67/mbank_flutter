import 'package:http/http.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';

class ApiFactory {
  Future<BannerResponse> getBanner() async {
    String url = ApiConstants.baseUrl + ApiConstants.bannerImage;
    print("Banner url: $url");
    final response = await get(Uri.parse(url));
    return bannerResponseFromJson(response.body);
  }
}

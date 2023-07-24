import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FooterBannerResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

import '../base/NetworkService.dart';

class BankBannerRepository {
  String tag = "BankBannerRepository";
  NetworkService networkService = NetworkService();

  BankBannerRepository();

  //Future<BannerResponse> getBankBanner() async => bankBannerApiService.getBankBanner();

  Future<ApiResult<BannerResponse>> getBankBanner(
      dynamic queryParamsArgs, dynamic headers) async {
    try {
      final response = await networkService.get(
          ApiConstants.bannerImage, queryParamsArgs, headers);
      return ApiResult.success(data: BannerResponse.fromJson(response));
    } on AppException catch (ex) {
      AppLog.e(tag, ex.message);
      return ApiResult.failure(error: ex);
    }
  }

  Future<ApiResult<FooterBannerResponse>> getFooterBanner(
      dynamic queryParamsArgs, dynamic headers) async {
    try {
      final response = await networkService.get(
          ApiConstants.footerImage, queryParamsArgs, headers);
      return ApiResult.success(data: FooterBannerResponse.fromJson(response));
    } on AppException catch (ex) {
      AppLog.e(tag, ex.message);
      return ApiResult.failure(error: ex);
    }
  }
}

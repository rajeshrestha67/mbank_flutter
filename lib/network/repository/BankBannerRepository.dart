import 'package:mbank_app_flutter/network/apiServices/BankBannerApiService.dart';

import '../apiResponse/BannerResponse.dart';

class BankBannerRepository {
  final BankBannerApiService bankBannerApiService;

  const BankBannerRepository({required this.bankBannerApiService});

  Future<BannerResponse> getBankBanner() async => bankBannerApiService.getBankBanner();

  //Future<BannerResponse> getBankFooterBanner() async => bankBannerApiService.getBankBanner();

}

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/LoginQuickServices/QrMerchantResponse/QrMerchantListResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponse.dart';

class LoadWalletRespository{
  NetworkService networkService = NetworkService();

  LoadWalletRespository();

  Future<ApiResult<LoadWalletResponse>> fetchLoadWalletDetails() async {
    try {
      final response =
      await networkService.get(ApiConstants.loadWallet,null, null);
      return ApiResult.success(data: LoadWalletResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
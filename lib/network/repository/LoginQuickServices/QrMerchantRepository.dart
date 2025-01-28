import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/LoginQuickServices/QrMerchantResponse/QrMerchantListResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class QrMerchantRepository{
  NetworkService networkService = NetworkService();

  QrMerchantRepository();

  Future<ApiResult<QrMerchantListResponse>> fetchQrMerchantDetails() async {
    try {
      final response =
      await networkService.get(ApiConstants.qrMerchantLists, null, null);
      return ApiResult.success(data: QrMerchantListResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
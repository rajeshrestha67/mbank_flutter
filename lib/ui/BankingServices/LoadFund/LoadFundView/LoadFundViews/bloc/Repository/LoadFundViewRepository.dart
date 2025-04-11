import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundViews/Model/LoadFundDetailsResponse.dart';

class LoadFundViewRepository {
  NetworkService networkService = NetworkService();

  LoadFundViewRepository();

  Future<ApiResult<LoadFundDetailsResponse>> loadFundDetails(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getLoadFundDetails, null, null);
      return ApiResult.success(data: LoadFundDetailsResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  // For Load Fund URL
  Uri _constructUrl(String baseUrl, Map<String, String> queryItems) {
    final endpoint = Uri.tryParse(baseUrl);
    if (endpoint == null) {
      throw AppException('Invalid base URL');
    }
    return endpoint.replace(queryParameters: queryItems);
  }

  Future<Uri> constructLoadFundUrlRequest({
    required String amount,
    required String remarks,
    required String accountNo,
    required String bankCode,
    required String paymentType,
  }) {
    try {
      return Future.value(_constructUrl(
        AppConstants.baseUrl + ApiConstants.getLoadFundUrl,
        {
          'amount': amount,
          'remarks': remarks,
          'accountNo': accountNo,
          'bankCode': bankCode,
          if (paymentType.isNotEmpty) 'payment_type': paymentType,
        },
      ));
    } catch (e) {
      throw AppException('Error constructing Load Fund URL');
    }
  }

  Future<Uri> constructLoadFundConnectIpsURLRequest({
    required String amount,
    required String remarks,
    required String accountNo,
  }) {
    try {
      return Future.value(_constructUrl(
        AppConstants.baseUrl + ApiConstants.getLoadFundConnectIpsUrl,
        {
          'amount': amount,
          'remarks': remarks,
          'accountNo': accountNo,
        },
      ));
    } catch (e) {
      throw AppException('Error constructing Load Fund Connect IPS URL');
    }
  }


}
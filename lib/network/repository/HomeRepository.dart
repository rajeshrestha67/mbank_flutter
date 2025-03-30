
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';

import '../../support/database/database.dart';
import 'package:mbank_app_flutter/support/database/AppDatabaseHelper.dart';

import '../apiResponse/CategoryResponse.dart';
import '../apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../apiResponse/customerDetailResponse/CustomerDetails.dart';

class HomeRepository {
  NetworkService networkService = NetworkService();

  HomeRepository();

  Future<ApiResult<BankingServiceResponse>> getBankingService() async {
    try {
      final response = await networkService.get(
          "${ApiConstants.bankingServices}/${AppConstants.clientId}",
          null,
          null);
      BankingServiceResponse bankingResponse = BankingServiceResponse.fromJson(response);
      for (var data in bankingResponse.details ?? []) {
        if (data.uniqueIdentifier == "load_from_connectIps" && data.type == "feature") {
          SharedPreferenceManager.setIsLoadFundConnectIPS(
              data.status == "Active"
          ); //will set true if active else false
        }
      }
      return ApiResult.success(data: BankingServiceResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<CategoryResponse>> getCategoryWiseService() async {
    try {
      Map<String, String> params = {'withService': 'true'};
      final response =
          await networkService.get(ApiConstants.category, params, null);
      return ApiResult.success(data: CategoryResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }


}

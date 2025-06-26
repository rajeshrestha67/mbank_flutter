import 'package:mbank_app_flutter/ui/services/revenuePayment/model/GovernementRevenueResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../../../../support/exceptions/AppException.dart';
import '../../../../../network/ApiConstants.dart';

class GovernmentRevenueRepository {
  NetworkService networkService = NetworkService();

  GovernmentRevenueRepository();

  Future<ApiResult<GovernmentRevenueResponse>> fetchRevenueDetails(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.revenueDetails, params, null);
      return ApiResult.success(data: GovernmentRevenueResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

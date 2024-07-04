import 'package:mbank_app_flutter/network/apiResponse/CoopActivitiesDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/ForexResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../apiResponse/CoopContactResponse.dart';

class ForexRepository {
  NetworkService networkService = NetworkService();

  ForexRepository();

  Future<ApiResult<ForexResponse>> fetchForexDetails() async {
    try {
      final params = <String, String>{
        'client': AppConstants.clientId,
      };
      final response =
          await networkService.get(ApiConstants.forex, params, null);
      return ApiResult.success(data: ForexResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

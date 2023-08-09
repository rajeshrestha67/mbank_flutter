import 'package:mbank_app_flutter/network/apiResponse/CoopActivitiesDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../apiResponse/CoopContactResponse.dart';

class CoopRepository {
  NetworkService networkService = NetworkService();

  final String coopActivityDetailUrl = "/getCoopdetail";

  Future<ApiResult<CoopActivitiesDetails>> fetchCoopActivityDetails() async {
    try {
      final params = <String, String>{
        'clientId': AppConstants.clientId,
        'pageNo': "1"
      };
      final response =
          await networkService.get(coopActivityDetailUrl, params, null);
      return ApiResult.success(data: CoopActivitiesDetails.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }


  Future<ApiResult<CoopContactResponse>> coopContactDetails(
      Map<String, dynamic> params) async {
    try {
      final response =
      await networkService.get(ApiConstants.coopContactDetail, params,null );
      return ApiResult.success(data: CoopContactResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

}

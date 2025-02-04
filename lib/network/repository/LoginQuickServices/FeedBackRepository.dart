import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class FeedBackRepository{
  NetworkService networkService = NetworkService();

  FeedBackRepository();

  Future<ApiResult<DefaultResponse>> feedBack(
      dynamic queryParamsArgs, dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(ApiConstants.feedbackSuggestion,queryParamsArgs, null,null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<DefaultResponse>> feedBackContactUs(
      dynamic queryParamsArgs, dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(ApiConstants.feedbackSubmitContactUs,queryParamsArgs, null,null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

}
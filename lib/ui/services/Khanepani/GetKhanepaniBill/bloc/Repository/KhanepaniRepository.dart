import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/KhanepaniBillResponse.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/model/KuklInquiry/KuklInquiryResponse.dart';

class KhanepaniRepository {
  NetworkService networkService = NetworkService();

  KhanepaniRepository();

  Future<ApiResult<KhanepaniBillResponse>> khanePaniBill(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getKhanepaniBill, queryParamsArgs, null);
      return ApiResult.success(data: KhanepaniBillResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<KuklInquiryResponse>> kuklInquiry(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.kuklInquiry,null, null,queryParamsArgs);
      return ApiResult.success(data: KuklInquiryResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> kuklPayment(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.kuklPayment,queryParamsArgs, null,bodyParams);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
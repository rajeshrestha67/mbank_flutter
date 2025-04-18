import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceForGeneric/RemittanceBenificaryIdType/RemittanceGenericIDTypeRespose.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceForGeneric/RemittanceBenificaryIdType/RemittanceGenericOccupationResponse.dart';
import 'package:mbank_app_flutter/ui/services/Remittance/Model/RemittanceServiceProvider/RemittanceServiceProviderResponse.dart';

import '../../Model/RemittanceReceiveRemit/RemittanceReceiveRemitGeneric/RemittanceReceiveRemitInfo.dart' show RemittanceReceiveRemitInfo;

class RemittanceRepository {
  NetworkService networkService = NetworkService();

  RemittanceRepository();

  //Generic Remittance
  Future<ApiResult<RemittanceServiceProviderResponse>> remittanceServiceProvider(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getRemittanceServiceProvider, null, null);
      return ApiResult.success(data: RemittanceServiceProviderResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<RemittanceReceiveRemitInfo>> remittanceReceiveRemit(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getRemittanceReceiveDetails, queryParamsArgs, null);
      return ApiResult.success(data: RemittanceReceiveRemitInfo.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<RemittanceGenericIdTypeRespose>> getRemittanceGenericIdType(
      ParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getGenericRemittanceIdDescription, null, null);
      return ApiResult.success(data: RemittanceGenericIdTypeRespose.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<RemittanceGenericOccupationResponse>> getRemittanceGenericOccupation(
      ParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getGenericRemittanceOccupation, null, null);
      return ApiResult.success(data: RemittanceGenericOccupationResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> remittanceGenericPayment(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          "${ApiConstants.payGenericRemittanceConfirm}", queryParamsArgs, null, bodyParams);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  //IME Remittance
  Future<ApiResult<DefaultResponse>> remittanceImeReceiveRemit(dynamic queryParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getImeRemittanceReceiveDetails, queryParamsArgs, null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
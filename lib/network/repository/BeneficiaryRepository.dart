import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/BeneficiaryResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../support/exceptions/AppException.dart';
import '../base/ApiResult.dart';

class BeneficiaryRepository {
  NetworkService networkService = NetworkService();

  BeneficiaryRepository();

  Future<ApiResult<BeneficiaryResponse>> getBeneficiary(
      Map<String, dynamic> params) async {
    try {
      final response =
          await networkService.get(ApiConstants.getBeneficiary, null, params);
      return ApiResult.success(data: BeneficiaryResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<BeneficiaryResponse>> addBeneficiary(Map<String, dynamic> beneficiaryDetails) async {
    var clientId={
      'client':AppConstants.clientId
    };
    try {
      final response =
      await networkService.post(ApiConstants.addBeneficiary,null,clientId,beneficiaryDetails);
      return ApiResult.success(data: BeneficiaryResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<BeneficiaryResponse>> updateBeneficiary(Map<String, dynamic> beneficiaryDetails) async {
    var clientId={
      'client':AppConstants.clientId
    };
    try {
      final response =
      await networkService.post(ApiConstants.updatedBeneficiary,null,clientId,beneficiaryDetails);
      return ApiResult.success(data: BeneficiaryResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<BeneficiaryResponse>> deleteBeneficiary(Map<String, dynamic> beneficiaryId) async {
    var clientId={
      'client':AppConstants.clientId
    };
    try {
      final response =
      await networkService.post(ApiConstants.deleteBeneficiary,beneficiaryId,clientId,null);
      return ApiResult.success(data: BeneficiaryResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/model/InsuranceGeneric/InsuranceGenericResponse.dart';

class InsuranceRepository {
  NetworkService networkService = NetworkService();

  InsuranceRepository();

  Future<ApiResult<InsuranceGenericResponse>> fetchInsuranceGenericPolicy(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.getInsurancePolicy, params, null);
      return ApiResult.success(data: InsuranceGenericResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> insurancePayment(dynamic params, dynamic body) async {
    try {
      final response = await networkService.post(ApiConstants.insurancePay, params, null,body);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
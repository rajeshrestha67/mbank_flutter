import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficDetails/TrafficBillResponse.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficFiscalYear/TrafficFiscalYearResponse.dart';

class TrafficRepository {
  NetworkService networkService = NetworkService();

  TrafficRepository();

  Future<ApiResult<TrafficBillResponse>> fetchTrafficDetails(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.govTrafficDetails, params, null);
      return ApiResult.success(data: TrafficBillResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<TrafficFiscalYearResponse>> fetchTrafficFiscalYear(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.getTrafficFiscalYear, params, null);
      return ApiResult.success(data: TrafficFiscalYearResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> requestTrafficPayment(dynamic params, dynamic body) async {
    try {
      final response = await networkService.post(ApiConstants.payTrafficBill, params, null,body);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
import 'package:mbank_app_flutter/network/apiResponse/OfferAndServicesResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/LoanAppResponse/LoanAppResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/productAppResponse/ProductAppResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/serviceAppResponse/ServiceAppResponse.dart';
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../base/ApiResult.dart';
import '../base/NetworkService.dart';

class ProductAndServicesRepository {
  NetworkService networkService = NetworkService();

  ProductAndServicesRepository();

  // productapp api
  Future<ApiResult<ProductAppResponse>> fetchProduct(Map<String, dynamic> headers) async {
    try {
      final response =
      await networkService.get(ApiConstants.productApp, null, headers);
      return ApiResult.success(data: ProductAppResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  // serviceapp api
  Future<ApiResult<ServiceAppResponse>> fetchService(Map<String, dynamic> headers) async {
    try {
      final response =
      await networkService.get(ApiConstants.serviceApp, null, headers);
      return ApiResult.success(data: ServiceAppResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  // loanapp api
  Future<ApiResult<LoanAppResponse>> fetchLoan(Map<String, dynamic> headers) async {
    try {
      final response =
      await networkService.get(ApiConstants.loadApp, null, headers);
      return ApiResult.success(data: LoanAppResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

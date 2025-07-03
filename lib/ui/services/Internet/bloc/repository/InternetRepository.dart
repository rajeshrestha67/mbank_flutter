import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetPackages/CgInternetPackagesResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/DishHomeInternetTv/DishHomeInternetResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralPackageResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackagesResponse.dart';

class InternetRepository {
  NetworkService networkService = NetworkService();

  InternetRepository();

  Future<ApiResult<InternetGenericPackagesResponse>> fetchInternetGenericPackages(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.getInternetPackage, params, null);
      return ApiResult.success(data: InternetGenericPackagesResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<InternetGeneralPackageResponse>> fetchInternetGeneralPackages(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.getInternetPackage, params, null);
      return ApiResult.success(data: InternetGeneralPackageResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DishHomeInternetResponse>> fetchDishHomeInternetPackages(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.getInternetPackage, params, null);
      return ApiResult.success(data: DishHomeInternetResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> internetPayment(dynamic params, dynamic body) async {
    try {
      final response = await networkService.post(ApiConstants.payInternetBill, params, null,body);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> tvPayment(dynamic params, dynamic body) async {
    try {
      final response = await networkService.post(ApiConstants.payTvPayment, params, null,body);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<CgInternetResponse>> fetchCgNetDetails(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.getCgNetCustomerDetails, params, null);
      return ApiResult.success(data: CgInternetResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<CgInternetPackagesResponse>> fetchCgNetPackages(Map<String, dynamic>? params) async {
    try {
      final response = await networkService.get(ApiConstants.getCgInternetPackages, params, null);
      return ApiResult.success(data: CgInternetPackagesResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> cgInternetPayment(dynamic params, dynamic body) async {
    try {
      final response = await networkService.post(ApiConstants.cgNetPayment, params, null,body);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
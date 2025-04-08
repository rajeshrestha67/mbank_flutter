import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaLocationResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaSeatBooking/BusSewaSeatBookingResponse.dart';

class BusSewaRepository {
  final NetworkService networkService = NetworkService();

  BusSewaRepository();

  Future<ApiResult<BusSewaLocationResponse>> getBusSewaLocation(
      ParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getBusSewaRoutes, null, null);
      return ApiResult.success(data: BusSewaLocationResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<BusSewaTripResponse>> getBusSewaTrips(
      ParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.get(
          ApiConstants.getBusSewaTrips, ParamsArgs, null);
      return ApiResult.success(data: BusSewaTripResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<BusSewaSeatBookingResponse>> getBusSewaSeatBooking(
      ParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.getBusSewaSeatBooking, ParamsArgs, null,bodyParams);
      return ApiResult.success(data: BusSewaSeatBookingResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> payBusSewa(
      ParamsArgs,
      dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(
          ApiConstants.payBusSewa, ParamsArgs, null,bodyParams);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
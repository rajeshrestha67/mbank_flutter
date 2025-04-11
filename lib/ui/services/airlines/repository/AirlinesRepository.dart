import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/airlines/flightBookView/model/FlightBookResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesLocationsResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesNationalityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/FlightReserveResponse.dart';

class AirlinesRepository {
  NetworkService networkService = NetworkService();

  AirlinesRepository();

  Future<ApiResult<AirlinesNationalityResponse>> getAirlinesNationality() async {
    try {
      final response = await networkService.post(ApiConstants.airlinesNationality, null, null, null);
      return ApiResult.success(data: AirlinesNationalityResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<AirlinesLocationsResponse>> getAirlinesLocations() async {
    try {
      final response = await networkService.post(ApiConstants.airlinesLocation, null, null, null);
      return ApiResult.success(data: AirlinesLocationsResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<AirlinesFlightAvailabilityResponse>> getFlightAvailability(dynamic params) async {
    try {
      final response = await networkService.post(ApiConstants.airlinesFlightAvailability, null, null, params);
      return ApiResult.success(data: AirlinesFlightAvailabilityResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<FlightReserveResponse>> reserveFlight(dynamic params) async {
    try {
      final response = await networkService.post(ApiConstants.airlinesFlightReserve, null, null, params);
      return ApiResult.success(data: FlightReserveResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<FlightBookResponse>> bookFlight(dynamic params) async {
    try {
      final response = await networkService.post(ApiConstants.bookFlight, null, null, params);
      return ApiResult.success(data: FlightBookResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

}

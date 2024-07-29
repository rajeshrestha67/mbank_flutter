import 'package:mbank_app_flutter/network/apiResponse/OfferAndServicesResponse.dart';
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../base/ApiResult.dart';
import '../base/NetworkService.dart';

class OfferAndServicesRepository {
  NetworkService networkService = NetworkService();

  OfferAndServicesRepository();

  Future<ApiResult<OfferAndServicesResponse>> fetchOfferAndServicesDetails(Map<String, dynamic> params,  Map<String, dynamic> headers) async {
    try {
      final response =
      await networkService.get(ApiConstants.offerAndServices, params, headers);
      return ApiResult.success(data: OfferAndServicesResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}

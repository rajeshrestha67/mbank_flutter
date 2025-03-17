import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaBillDetailResponse.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaBillPaymentResponse.dart';

class NeaRepository {
  final NetworkService networkService = NetworkService();

  NeaRepository();

  Future<ApiResult<NeaBillDetailResponse>> getNeaBillDetails(dynamic params) async {
    try {
      final response = await networkService.get(ApiConstants.neaBill, params, null);
      return ApiResult.success(data: NeaBillDetailResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }

  Future<ApiResult<NeaBillPaymentResponse>> payNeaBill(dynamic params, dynamic body) async {
    try {
      final response = await networkService.post(ApiConstants.neaPay, params, null, body);
      return ApiResult.success(data: NeaBillPaymentResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
}

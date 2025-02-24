import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QrEtellerPaymentResponse.dart';

class QrPaymentRepository {
  final NetworkService networkService = NetworkService();

  QrPaymentRepository();

  Future<ApiResult<QrEtellerPaymentResponse>> qrEtellerPayment(
      dynamic bodyParams) async {
    try {
      final response =
          await networkService.post(ApiConstants.qrPay, bodyParams, null, null);
      return ApiResult.success(
          data: QrEtellerPaymentResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
}

import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';

class GovernmentRevenuePaymentPojo{
  Services? service;
  String? voucherCode;
  String? amount;
  Map<String, String>? hashResponse;

  GovernmentRevenuePaymentPojo({
    this.service,
    this.voucherCode,
    this.amount,
    this.hashResponse,
  });
}
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';

class QrScanPojo{
  String? code;
  String? mobileNumber;
  String? name;
  String? email;
  bool? isEteller;
  QPayMerchantDetailResponse? qPayMerchantDetailResponse;
  QrScanPojo({
    this.code,
    this.mobileNumber,
    this.name,
    this.email,
    this.isEteller,
    this.qPayMerchantDetailResponse
  });
}
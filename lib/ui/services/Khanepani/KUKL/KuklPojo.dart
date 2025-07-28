import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/model/KuklInquiry/KuklInquiryDetail.dart';

class KuklPojo{
  Services? service;
  String? counter;
  String? customerInputCode;
  String? customerType;
  KuklInquiryDetail? kuklInquiryDetail;
  Map<String, String>? hashResponse;
  KuklPojo({
    this.service,
    this.counter,
    this.customerInputCode,
    this.customerType,
    this.kuklInquiryDetail,
    this.hashResponse
});
}
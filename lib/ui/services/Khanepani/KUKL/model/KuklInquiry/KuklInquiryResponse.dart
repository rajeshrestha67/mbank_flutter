import 'KuklInquiryDetail.dart';

class KuklInquiryResponse {
  KuklInquiryResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  KuklInquiryResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'];
    detail = json['detail'] != null ? KuklInquiryDetail.fromJson(json['detail']) : null;
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  dynamic details;
  KuklInquiryDetail? detail;
  dynamic packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    map['details'] = details;
    if (detail != null) {
      map['detail'] = detail?.toJson();
    }
    map['packages'] = packages;
    return map;
  }

}
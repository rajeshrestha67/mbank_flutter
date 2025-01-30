import 'QrMerchantListDetails.dart';

class QrMerchantListResponse {
  QrMerchantListResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,});

  QrMerchantListResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(QrMerchantListDetails.fromJson(v));
      });
    }
    detail = json['detail'];
  }
  String? status;
  String? code;
  String? message;
  List<QrMerchantListDetails>? details;
  dynamic detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (details != null) {
      map['details'] = details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = detail;
    return map;
  }

}
import 'TrafficBillDetails.dart';

class TrafficBillResponse {
  TrafficBillResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  TrafficBillResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'] != null ? TrafficBillDetails.fromJson(json['details']) : null;
    detail = json['detail'];
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  TrafficBillDetails? details;
  dynamic detail;
  dynamic packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (details != null) {
      map['details'] = details?.toJson();
    }
    map['detail'] = detail;
    map['packages'] = packages;
    return map;
  }

}
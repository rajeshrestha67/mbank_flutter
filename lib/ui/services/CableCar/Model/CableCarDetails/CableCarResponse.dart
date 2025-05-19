import 'CableCarDetails.dart';

class CableCarResponse {
  CableCarResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  CableCarResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'] != null ? CableCarDetails.fromJson(json['details']) : null;
    detail = json['detail'];
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  CableCarDetails? details;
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
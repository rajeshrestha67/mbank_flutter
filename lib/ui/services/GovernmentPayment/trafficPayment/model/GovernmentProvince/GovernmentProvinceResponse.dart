import 'GovernmentProvinceDetails.dart';

class GovernmentProvinceResponse {
  GovernmentProvinceResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  GovernmentProvinceResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(GovernmentProvinceDetails.fromJson(v));
      });
    }
    detail = json['detail'];
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  List<GovernmentProvinceDetails>? details;
  dynamic detail;
  dynamic packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (details != null) {
      map['details'] = details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = detail;
    map['packages'] = packages;
    return map;
  }

}
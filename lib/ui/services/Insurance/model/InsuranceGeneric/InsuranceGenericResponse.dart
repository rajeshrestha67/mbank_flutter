import 'InsuranceGenericDetails.dart';

class InsuranceGenericResponse {
  InsuranceGenericResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  InsuranceGenericResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'] != null ? InsuranceGenericDetails.fromJson(json['details']) : null;
    detail = json['detail'];
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  InsuranceGenericDetails? details;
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
import 'ServiceAppResponseDetails.dart';

class ServiceAppResponse {
  ServiceAppResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,});

  ServiceAppResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(ServiceAppResponseDetails.fromJson(v));
      });
    }
    detail = json['detail'];
  }
  String? status;
  String? code;
  String? message;
  List<ServiceAppResponseDetails>? details;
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
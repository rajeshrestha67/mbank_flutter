import 'KhanepaniGetCounterResponseDetails.dart';

class KhanepaniGetCounterResponse {
  KhanepaniGetCounterResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  KhanepaniGetCounterResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(KhanepaniGetCounterResponseDetails.fromJson(v));
      });
    }
    detail = json['detail'];
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  List<KhanepaniGetCounterResponseDetails>? details;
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
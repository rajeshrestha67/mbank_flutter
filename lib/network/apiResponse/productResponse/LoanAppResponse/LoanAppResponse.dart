import 'LoanAppResponseDetailsDetails.dart';

class LoanAppResponse {
  LoanAppResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,});

  LoanAppResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(LoanAppResponseDetails.fromJson(v));
      });
    }
    detail = json['detail'];
  }
  String? status;
  String? code;
  String? message;
  List<LoanAppResponseDetails>? details;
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
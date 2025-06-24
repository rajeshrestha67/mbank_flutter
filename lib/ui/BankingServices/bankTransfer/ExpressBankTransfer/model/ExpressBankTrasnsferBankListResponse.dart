import 'ExpressBankTrasnsferBankListDetails.dart';

class ExpressBankTrasnsferBankListResponse {
  ExpressBankTrasnsferBankListResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  ExpressBankTrasnsferBankListResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(ExpressBankTrasnsferBankListDetails.fromJson(v));
      });
    }
    detail = json['detail'];
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  List<ExpressBankTrasnsferBankListDetails>? details;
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
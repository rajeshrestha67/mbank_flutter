import 'TransactionHistoryResponseDetails.dart';

class TransactionHistoryResponse {
  TransactionHistoryResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,});

  TransactionHistoryResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'] != null ? TransactionHistoryResponseDetails.fromJson(json['details']) : null;
    detail = json['detail'];
  }
  String? status;
  String? code;
  String? message;
  TransactionHistoryResponseDetails? details;
  dynamic detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (details != null) {
      map['details'] = details?.toJson();
    }
    map['detail'] = detail;
    return map;
  }

}
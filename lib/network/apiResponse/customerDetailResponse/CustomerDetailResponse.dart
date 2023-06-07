import 'CustomerDetails.dart';

class CustomerDetailResponse {
  CustomerDetailResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,});

  CustomerDetailResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'] != null ? CustomerDetails.fromJson(json['details']) : null;
    detail = json['detail'];
  }
  String? status;
  String? code;
  String? message;
  CustomerDetails? details;
  dynamic detail;
CustomerDetailResponse copyWith({  String? status,
  String? code,
  String? message,
  CustomerDetails? details,
  dynamic detail,
}) => CustomerDetailResponse(  status: status ?? this.status,
  code: code ?? this.code,
  message: message ?? this.message,
  details: details ?? this.details,
  detail: detail ?? this.detail,
);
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
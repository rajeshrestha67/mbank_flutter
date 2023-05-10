import 'Details.dart';

class ErrorResponse {
  ErrorResponse({
    required this.status,
    required this.code,
    required this.message,
    required this.details,
  });

  ErrorResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(Details.fromJson(v));
      });
    }
  }

  String? status = "";
  String? code = "";
  String? message = "";
  List<Details>? details =  [];

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    map['details'] = details?.map((v) => v.toJson()).toList();
    return map;
  }
}

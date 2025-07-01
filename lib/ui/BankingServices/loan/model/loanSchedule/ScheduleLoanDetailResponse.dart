import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/ScheduleLoanDetails.dart';

class ScheduleLoanDetailResponse {
  ScheduleLoanDetailResponse({
    String? status,
    String? code,
    String? message,
    ScheduleLoanDetails? details,
    dynamic detail,
    dynamic packages,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
    _packages = packages;
  }

  ScheduleLoanDetailResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'] != null ? ScheduleLoanDetails.fromJson(json['details']) : null;
    _detail = json['detail'];
    _packages = json['packages'];
  }

  String? _status;
  String? _code;
  String? _message;
  ScheduleLoanDetails? _details;
  dynamic _detail;
  dynamic _packages;

  ScheduleLoanDetailResponse copyWith({
    String? status,
    String? code,
    String? message,
    ScheduleLoanDetails? details,
    dynamic detail,
    dynamic packages,
  }) =>
      ScheduleLoanDetailResponse(
        status: status ?? _status,
        code: code ?? _code,
        message: message ?? _message,
        details: details ?? _details,
        detail: detail ?? _detail,
        packages: packages ?? _packages,
      );

  String? get status => _status;

  String? get code => _code;

  String? get message => _message;

  ScheduleLoanDetails? get details => _details;

  dynamic get detail => _detail;

  dynamic get packages => _packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.toJson();
    }
    map['detail'] = _detail;
    map['packages'] = _packages;
    return map;
  }
}

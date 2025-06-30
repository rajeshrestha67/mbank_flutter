import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementDetails.dart';

class LoanStatementResponse {
  LoanStatementResponse({
    String? status,
    String? code,
    String? message,
    List<LoanStatementDetails>? details,
    String? detail,
    dynamic packages,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
    _packages = packages;
  }

  LoanStatementResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(LoanStatementDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
    _packages = json['packages'];
  }

  String? _status;
  String? _code;
  String? _message;
  List<LoanStatementDetails>? _details;
  String? _detail;
  dynamic _packages;

  LoanStatementResponse copyWith({
    String? status,
    String? code,
    String? message,
    List<LoanStatementDetails>? details,
    String? detail,
    dynamic packages,
  }) =>
      LoanStatementResponse(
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

  List<LoanStatementDetails>? get details => _details;

  String? get detail => _detail;

  dynamic get packages => _packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = _detail;
    map['packages'] = _packages;
    return map;
  }
}

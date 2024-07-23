import 'MiniStatmentResponseDetails.dart';

/// status : "SUCCCESS"
/// code : "M0000"
/// message : "Success"
/// details : {"ministatementList":[{"transactionDate":"2024-07-22","remarks":"Ncell Payment","isCredit":false,"amount":100.0,"transactionCode":"N","credit":false}],"availableBalance":10000.0,"balanceDate":"2024-07-22"}
/// detail : null

class MiniStatementResponse {
  MiniStatementResponse({
    String? status,
    String? code,
    String? message,
    MiniStatementResponseDetails? details,
    dynamic detail,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
  }

  MiniStatementResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details =
        json['details'] != null ? MiniStatementResponseDetails.fromJson(json['details']) : null;
    _detail = json['detail'];
  }

  String? _status;
  String? _code;
  String? _message;
  MiniStatementResponseDetails? _details;
  dynamic _detail;

  MiniStatementResponse copyWith({
    String? status,
    String? code,
    String? message,
    MiniStatementResponseDetails? details,
    dynamic detail,
  }) =>
      MiniStatementResponse(
        status: status ?? _status,
        code: code ?? _code,
        message: message ?? _message,
        details: details ?? _details,
        detail: detail ?? _detail,
      );

  String? get status => _status;

  String? get code => _code;

  String? get message => _message;

  MiniStatementResponseDetails? get details => _details;

  dynamic get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.toJson();
    }
    map['detail'] = _detail;
    return map;
  }
}

/// ministatementList : [{"transactionDate":"2024-07-22","remarks":"Ncell Payment","isCredit":false,"amount":100.0,"transactionCode":"N","credit":false}]
/// availableBalance : 10000.0
/// balanceDate : "2024-07-22"

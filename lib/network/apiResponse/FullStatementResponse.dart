
import 'FullStatementResponseDetails.dart';

class FullStatementResponse {
  FullStatementResponse({
      String? status,
      String? code,
      String? message,
      FullStatementResponseDetails? details,
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  FullStatementResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'] != null ? FullStatementResponseDetails.fromJson(json['details']) : null;
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  FullStatementResponseDetails? _details;
  dynamic _detail;
FullStatementResponse copyWith({  String? status,
  String? code,
  String? message,
  FullStatementResponseDetails? details,
  dynamic detail,
}) => FullStatementResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  FullStatementResponseDetails? get details => _details;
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

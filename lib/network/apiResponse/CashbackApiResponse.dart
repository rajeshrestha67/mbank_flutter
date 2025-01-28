/// status : "SUCCESS"
/// code : "M0000"
/// message : "Success"
/// details : 10.0 //dynamic object
/// detail : null

class CashbackApiResponse {
  CashbackApiResponse({
    String? status,
    String? code,
    String? message,
    num? details,
    dynamic detail,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
  }

  CashbackApiResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'];
    _detail = json['detail'];
  }

  String? _status;
  String? _code;
  String? _message;
  num? _details;
  dynamic _detail;

  CashbackApiResponse copyWith({
    String? status,
    String? code,
    String? message,
    num? details,
    dynamic detail,
  }) =>
      CashbackApiResponse(
        status: status ?? _status,
        code: code ?? _code,
        message: message ?? _message,
        details: details ?? _details,
        detail: detail ?? _detail,
      );

  String? get status => _status;

  String? get code => _code;

  String? get message => _message;

  num? get details => _details;

  dynamic get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    map['details'] = _details;
    map['detail'] = _detail;
    return map;
  }
}

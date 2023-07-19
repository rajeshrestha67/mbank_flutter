/// status : "Success"
/// code : "M0000"
/// message : "Beneficiary Name Matches With Account Holder Name"
/// details : null
/// detail : {"status":"valid","message":"Beneficiary Name Matches With Account Holder Name","matchPercentage":100.0}

class ValidationResponse {
  ValidationResponse({
      String? status, 
      String? code, 
      String? message, 
      dynamic details,
    ValidationResponse? detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  ValidationResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'];
    _detail = json['detail'] != null ? ValidationResponse.fromJson(json['detail']) : null;
  }
  String? _status;
  String? _code;
  String? _message;
  dynamic _details;
  ValidationResponse? _detail;
ValidationResponse copyWith({  String? status,
  String? code,
  String? message,
  dynamic details,
  ValidationResponse? detail,
}) => ValidationResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  dynamic get details => _details;
  ValidationResponse? get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    map['details'] = _details;
    if (_detail != null) {
      map['detail'] = _detail?.toJson();
    }
    return map;
  }

}

/// status : "valid"
/// message : "Beneficiary Name Matches With Account Holder Name"
/// matchPercentage : 100.0


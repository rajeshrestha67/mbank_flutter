import 'RequestOtpResponseDetail.dart';


class RequestOtpResponse {
  RequestOtpResponse({
      String? status, 
      String? code, 
      String? message, 
      dynamic details,
    RequestOtpResponseDetail? detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  RequestOtpResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'];
    _detail = json['detail'] != null ? RequestOtpResponseDetail.fromJson(json['detail']) : null;
  }
  String? _status;
  String? _code;
  String? _message;
  dynamic _details;
  RequestOtpResponseDetail? _detail;
RequestOtpResponse copyWith({  String? status,
  String? code,
  String? message,
  dynamic details,
  RequestOtpResponseDetail? detail,
}) => RequestOtpResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  dynamic get details => _details;
  RequestOtpResponseDetail? get detail => _detail;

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



import 'FundTransferPayResponseDetail.dart';


class FundTransferPayResponse {
  FundTransferPayResponse({
      String? status, 
      String? code, 
      String? message, 
      dynamic details,
    FundTransferPayResponseDetail? detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  FundTransferPayResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'];
    _detail = json['detail'] != null ? FundTransferPayResponseDetail.fromJson(json['detail']) : null;
  }
  String? _status;
  String? _code;
  String? _message;
  dynamic _details;
  FundTransferPayResponseDetail? _detail;
FundTransferPayResponse copyWith({  String? status,
  String? code,
  String? message,
  dynamic details,
  FundTransferPayResponseDetail? detail,
}) => FundTransferPayResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  dynamic get details => _details;
  FundTransferPayResponseDetail? get detail => _detail;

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



import 'TransactionAnalyticsResponseDetails.dart';

/// status : "Success"
/// code : "M0000"
/// message : "Transaction Data Successfully Fetched"
/// details : {"incomingTotal":30.0,"outgoingTotal":15970.0,"incomingDetails":[{"amount":10.0,"title":"System Settlement"},{"amount":20.0,"title":"Incoming Remittance"}],"outgoingDetails":[{"amount":15864.0,"title":"Merchant Payment"},{"amount":50.0,"title":"CardLess Transfer"},{"amount":18.0,"title":"Load Wallet"},{"amount":20.0,"title":"Bank To Bank Transfer"},{"amount":18.0,"title":"Load Fund To bank"}]}
/// detail : null

class TransactionAnalyticsResponse {
  TransactionAnalyticsResponse({
      String? status, 
      String? code, 
      String? message,
    TransactionAnalyticsResponseDetails? details,
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  TransactionAnalyticsResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'] != null ? TransactionAnalyticsResponseDetails.fromJson(json['details']) : null;
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  TransactionAnalyticsResponseDetails? _details;
  dynamic _detail;
TransactionAnalyticsResponse copyWith({  String? status,
  String? code,
  String? message,
  TransactionAnalyticsResponseDetails? details,
  dynamic detail,
}) => TransactionAnalyticsResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  TransactionAnalyticsResponseDetails? get details => _details;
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

/// incomingTotal : 30.0
/// outgoingTotal : 15970.0
/// incomingDetails : [{"amount":10.0,"title":"System Settlement"},{"amount":20.0,"title":"Incoming Remittance"}]
/// outgoingDetails : [{"amount":15864.0,"title":"Merchant Payment"},{"amount":50.0,"title":"CardLess Transfer"},{"amount":18.0,"title":"Load Wallet"},{"amount":20.0,"title":"Bank To Bank Transfer"},{"amount":18.0,"title":"Load Fund To bank"}]


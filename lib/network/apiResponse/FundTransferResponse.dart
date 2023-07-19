import 'FundTransferResponseDetails.dart';

/// status : "SUCCESS"
/// code : "M0000"
/// message : "Your fund transfer of NPR 222.0 to a/c No. qqwee was successful as of Wed Jul 19 16:25:43 NPT 2023 Thank you.-Sadasya Sewa Saving & Credit Co-operative Ltd."
/// details : null
/// detail : {"transactionIdentifier":"903941143070366"}

class FundTransferResponse {
  FundTransferResponse({
      String? status, 
      String? code, 
      String? message, 
      dynamic details,
    FundTransferResponseDetails? detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  FundTransferResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'];
    _detail = json['detail'] != null ? FundTransferResponseDetails.fromJson(json['detail']) : null;
  }
  String? _status;
  String? _code;
  String? _message;
  dynamic _details;
  FundTransferResponseDetails? _detail;
FundTransferResponse copyWith({  String? status,
  String? code,
  String? message,
  dynamic details,
  FundTransferResponseDetails? detail,
}) => FundTransferResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  dynamic get details => _details;
  FundTransferResponseDetails? get detail => _detail;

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

/// transactionIdentifier : "903941143070366"


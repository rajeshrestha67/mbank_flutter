import 'BeneficiaryResponseDetails.dart';

/// status : "SUCCESS"
/// code : "M0000"
/// message : "Success"
/// details : [{"id":16603,"name":"barkha","accountNumber":"001qqwee","bankName":"Sadasya Sewa Saving & Credit Co-operative Ltd.","bankBranchName":"KOTESHWOR","branchCode":"001","bankId":13,"bankBranchId":45,"beneficiaryFlag":false},{"id":16647,"name":"ggg","accountNumber":"001ggg","bankName":"Sadasya Sewa Saving & Credit Co-operative Ltd.","bankBranchName":"KOTESHWOR","branchCode":"001","bankId":13,"bankBranchId":45,"beneficiaryFlag":false}]
/// detail : null

class BeneficiaryResponse {
  BeneficiaryResponse({
      String? status, 
      String? code, 
      String? message, 
      List<BeneficiaryResponseDetails>? details,
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  BeneficiaryResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(BeneficiaryResponseDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<BeneficiaryResponseDetails>? _details;
  dynamic _detail;
BeneficiaryResponse copyWith({  String? status,
  String? code,
  String? message,
  List<BeneficiaryResponseDetails>? details,
  dynamic detail,
}) => BeneficiaryResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<BeneficiaryResponseDetails>? get details => _details;
  dynamic get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = _detail;
    return map;
  }

}

/// id : 16603
/// name : "barkha"
/// accountNumber : "001qqwee"
/// bankName : "Sadasya Sewa Saving & Credit Co-operative Ltd."
/// bankBranchName : "KOTESHWOR"
/// branchCode : "001"
/// bankId : 13
/// bankBranchId : 45
/// beneficiaryFlag : false


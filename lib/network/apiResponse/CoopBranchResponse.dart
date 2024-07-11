import 'CoopBranchResponseDetails.dart';

/// status : "SUCCESS"
/// code : "M0000"
/// message : "Success"
/// details : [{"id":249,"name":"NEWROAD","address":"NEWROAD","branchCode":"001","bank":"Aarati Multipurpose Cooperative Ltd.","city":"KATHMANDU","checker":true,"maker":true,"state":"Province No. 3","bankId":191,"bankCode":"AARATI","cbsBranchCode":"001","email":"aaratimulticoop@gmail.com","branchId":"AARATI001","latitude":"27.70392","longitude":"85.3083397","info":"","nchl":"","fax":"","telephoneNumber":"01-5367636 / 01-5364019","branchManager":"","createdDate":"2019-06-14 15:09:36.0"}]
/// detail : null

class CoopBranchResponse {
  CoopBranchResponse({
      String? status, 
      String? code, 
      String? message, 
      List<CoopBranchResponseDetails>? details,
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  CoopBranchResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(CoopBranchResponseDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<CoopBranchResponseDetails>? _details;
  dynamic _detail;
CoopBranchResponse copyWith({  String? status,
  String? code,
  String? message,
  List<CoopBranchResponseDetails>? details,
  dynamic detail,
}) => CoopBranchResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<CoopBranchResponseDetails>? get details => _details;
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

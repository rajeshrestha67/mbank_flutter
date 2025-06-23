import 'ShareDetails.dart';

class ShareResponse {
  ShareResponse({
      String? status, 
      String? code, 
      String? message, 
      List<ShareDetails>? details,
      dynamic detail, 
      dynamic packages,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
    _packages = packages;
}

  ShareResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(ShareDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
    _packages = json['packages'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<ShareDetails>? _details;
  dynamic _detail;
  dynamic _packages;

  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<ShareDetails>? get details => _details;
  dynamic get detail => _detail;
  dynamic get packages => _packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = _detail;
    map['packages'] = _packages;
    return map;
  }

}
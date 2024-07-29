import 'OfferAndServicesResponseDetails.dart';

class OfferAndServicesResponse {
  OfferAndServicesResponse({
      String? status, 
      String? code, 
      String? message, 
      List<OfferAndServicesResponseDetails>? details,
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  OfferAndServicesResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(OfferAndServicesResponseDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<OfferAndServicesResponseDetails>? _details;
  dynamic _detail;
OfferAndServicesResponse copyWith({  String? status,
  String? code,
  String? message,
  List<OfferAndServicesResponseDetails>? details,
  dynamic detail,
}) => OfferAndServicesResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<OfferAndServicesResponseDetails>? get details => _details;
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

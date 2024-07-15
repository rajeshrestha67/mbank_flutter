import 'EventResponseDetails.dart';

/// status : "Success"
/// code : "M0000"
/// message : "Offer Service Fetched"
/// details : [{"id":2,"title":"Test","description":"This is a test Ncell Data Pack offer.","webUrl":null,"imageUrl":null,"service":"Ncell Data Pack","destination":null,"serviceIdentifier":"ncell_data_pack","buttonLabel":"Ncell Data Pack","webService":false},{"id":3,"title":"Test 2","description":"This is test NTC Data Pack Offer.","webUrl":null,"imageUrl":"/mbank/offerCarousel/offer_Carousel-20240619085004266.png","service":"NTC Data Pack","destination":null,"serviceIdentifier":"ntc_data_pack","buttonLabel":"NTC Data Pack","webService":false}]
/// detail : null

class EventResponse {
  EventResponse({
      String? status, 
      String? code, 
      String? message, 
      List<EventResponseDetails>? details,
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  EventResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(EventResponseDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<EventResponseDetails>? _details;
  dynamic _detail;
EventResponse copyWith({  String? status,
  String? code,
  String? message,
  List<EventResponseDetails>? details,
  dynamic detail,
}) => EventResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<EventResponseDetails>? get details => _details;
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

class BankingServiceResponse {
  BankingServiceResponse({
      String? status, 
      String? code, 
      String? message, 
      List<BankingServiceDetails>? details, 
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  BankingServiceResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(BankingServiceDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<BankingServiceDetails>? _details;
  dynamic _detail;

  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<BankingServiceDetails>? get details => _details;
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

class BankingServiceDetails {
  BankingServiceDetails({
      String? name, 
      String? uniqueIdentifier, 
      String? type, 
      String? status, 
      String? imageUrl, 
      num? appOrder, 
      bool? isNewService,}){
    _name = name;
    _uniqueIdentifier = uniqueIdentifier;
    _type = type;
    _status = status;
    _imageUrl = imageUrl;
    _appOrder = appOrder;
    _new = isNewService;
}

  BankingServiceDetails.fromJson(dynamic json) {
    _name = json['name'];
    _uniqueIdentifier = json['uniqueIdentifier'];
    _type = json['type'];
    _status = json['status'];
    _imageUrl = json['imageUrl'];
    _appOrder = json['appOrder'];
    _new = json['new'];
  }
  String? _name;
  String? _uniqueIdentifier;
  String? _type;
  String? _status;
  String? _imageUrl;
  num? _appOrder;
  bool? _new;

  String? get name => _name;
  String? get uniqueIdentifier => _uniqueIdentifier;
  String? get type => _type;
  String? get status => _status;
  String? get imageUrl => _imageUrl;
  num? get appOrder => _appOrder;
  bool? get isNewService => _new;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['uniqueIdentifier'] = _uniqueIdentifier;
    map['type'] = _type;
    map['status'] = _status;
    map['imageUrl'] = _imageUrl;
    map['appOrder'] = _appOrder;
    map['new'] = _new;
    return map;
  }

}
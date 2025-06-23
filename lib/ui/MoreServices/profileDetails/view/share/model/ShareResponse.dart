class ShareResponse {
  ShareResponse({
      String? status, 
      String? code, 
      String? message, 
      List<Details>? details, 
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
        _details?.add(Details.fromJson(v));
      });
    }
    _detail = json['detail'];
    _packages = json['packages'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<Details>? _details;
  dynamic _detail;
  dynamic _packages;

  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<Details>? get details => _details;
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

class Details {
  Details({
      dynamic profileId, 
      String? creationDateNP, 
      String? accountNumber, 
      String? balance, 
      String? kittaNumber,}){
    _profileId = profileId;
    _creationDateNP = creationDateNP;
    _accountNumber = accountNumber;
    _balance = balance;
    _kittaNumber = kittaNumber;
}

  Details.fromJson(dynamic json) {
    _profileId = json['profileId'];
    _creationDateNP = json['creationDateNP'];
    _accountNumber = json['accountNumber'];
    _balance = json['balance'];
    _kittaNumber = json['kittaNumber'];
  }
  dynamic _profileId;
  String? _creationDateNP;
  String? _accountNumber;
  String? _balance;
  String? _kittaNumber;

  dynamic get profileId => _profileId;
  String? get creationDateNP => _creationDateNP;
  String? get accountNumber => _accountNumber;
  String? get balance => _balance;
  String? get kittaNumber => _kittaNumber;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['profileId'] = _profileId;
    map['creationDateNP'] = _creationDateNP;
    map['accountNumber'] = _accountNumber;
    map['balance'] = _balance;
    map['kittaNumber'] = _kittaNumber;
    return map;
  }

}

class OfferAndServicesResponseDetails {
  OfferAndServicesResponseDetails({
    String? title,
    String? info,
    dynamic bankId,
    String? bank,
    dynamic id,
    String? type,}){
    _title = title;
    _info = info;
    _bankId = bankId;
    _bank = bank;
    _id = id;
    _type = type;
  }

  OfferAndServicesResponseDetails.fromJson(dynamic json) {
    _title = json['title'];
    _info = json['info'];
    _bankId = json['bankId'];
    _bank = json['bank'];
    _id = json['id'];
    _type = json['type'];
  }
  String? _title;
  String? _info;
  dynamic _bankId;
  String? _bank;
  dynamic _id;
  String? _type;
  OfferAndServicesResponseDetails copyWith({  String? title,
    String? info,
    dynamic bankId,
    String? bank,
    dynamic id,
    String? type,
  }) => OfferAndServicesResponseDetails(  title: title ?? _title,
    info: info ?? _info,
    bankId: bankId ?? _bankId,
    bank: bank ?? _bank,
    id: id ?? _id,
    type: type ?? _type,
  );
  String? get title => _title;
  String? get info => _info;
  dynamic get bankId => _bankId;
  String? get bank => _bank;
  dynamic get id => _id;
  String? get type => _type;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['info'] = _info;
    map['bankId'] = _bankId;
    map['bank'] = _bank;
    map['id'] = _id;
    map['type'] = _type;
    return map;
  }

}
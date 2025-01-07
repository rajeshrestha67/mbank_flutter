class DataPackPackageResponseDetails {
  DataPackPackageResponseDetails({
    HashResponse? hashResponse,
    List<Packages>? packages,}){
    _hashResponse = hashResponse;
    _packages = packages;
  }

  DataPackPackageResponseDetails.fromJson(dynamic json) {
    _hashResponse = json['hashResponse'] != null ? HashResponse.fromJson(json['hashResponse']) : null;
    if (json['packages'] != null) {
      _packages = [];
      json['packages'].forEach((v) {
        _packages?.add(Packages.fromJson(v));
      });
    }
  }
  HashResponse? _hashResponse;
  List<Packages>? _packages;

  DataPackPackageResponseDetails copyWith({  HashResponse? hashResponse,
    List<Packages>? packages,
  }) => DataPackPackageResponseDetails(  hashResponse: hashResponse ?? _hashResponse,
    packages: packages ?? _packages,
  );
  HashResponse? get hashResponse => _hashResponse;
  List<Packages>? get packages => _packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_hashResponse != null) {
      map['hashResponse'] = _hashResponse?.toJson();
    }
    if (_packages != null) {
      map['packages'] = _packages?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Packages {
  Packages({
    String? code,
    String? name,
    String? description,
    String? validity,
    num? amount,
    String? category,
    dynamic subscriberType,
    String? imagePath,}){
    _code = code;
    _name = name;
    _description = description;
    _validity = validity;
    _amount = amount;
    _category = category;
    _subscriberType = subscriberType;
    _imagePath = imagePath;
  }

  Packages.fromJson(dynamic json) {
    _code = json['code'];
    _name = json['name'];
    _description = json['description'];
    _validity = json['validity'];
    _amount = json['amount'];
    _category = json['category'];
    _subscriberType = json['subscriberType'];
    _imagePath = json['imagePath'];
  }
  String? _code;
  String? _name;
  String? _description;
  String? _validity;
  num? _amount;
  String? _category;
  dynamic _subscriberType;
  String? _imagePath;
  Packages copyWith({  String? code,
    String? name,
    String? description,
    String? validity,
    num? amount,
    String? category,
    dynamic subscriberType,
    String? imagePath,
  }) => Packages(  code: code ?? _code,
    name: name ?? _name,
    description: description ?? _description,
    validity: validity ?? _validity,
    amount: amount ?? _amount,
    category: category ?? _category,
    subscriberType: subscriberType ?? _subscriberType,
    imagePath: imagePath ?? _imagePath,
  );
  String? get code => _code;
  String? get name => _name;
  String? get description => _description;
  String? get validity => _validity;
  num? get amount => _amount;
  String? get category => _category;
  dynamic get subscriberType => _subscriberType;
  String? get imagePath => _imagePath;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = _code;
    map['name'] = _name;
    map['description'] = _description;
    map['validity'] = _validity;
    map['amount'] = _amount;
    map['category'] = _category;
    map['subscriberType'] = _subscriberType;
    map['imagePath'] = _imagePath;
    return map;
  }

}

class HashResponse {
  HashResponse({
    String? resultMessage,
    String? status,}){
    _resultMessage = resultMessage;
    _status = status;
  }

  HashResponse.fromJson(dynamic json) {
    _resultMessage = json['Result Message'];
    _status = json['status'];
  }
  String? _resultMessage;
  String? _status;
  HashResponse copyWith({  String? resultMessage,
    String? status,
  }) => HashResponse(  resultMessage: resultMessage ?? _resultMessage,
    status: status ?? _status,
  );
  String? get resultMessage => _resultMessage;
  String? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Result Message'] = _resultMessage;
    map['status'] = _status;
    return map;
  }

}
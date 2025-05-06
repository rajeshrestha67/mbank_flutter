class CategoryResponse {
  CategoryResponse({
      String? status, 
      String? code, 
      String? message, 
      List<CategoryDetails>? details,
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  CategoryResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(CategoryDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<CategoryDetails>? _details;
  dynamic _detail;

  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<CategoryDetails>? get details => _details;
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

class CategoryDetails {
  CategoryDetails({
      num? id, 
      String? name, 
      String? imageUrl, 
      String? uniqueIdentifier, 
      bool? isNew, 
      num? appOrder, 
      List<Services>? services,}){
    _id = id;
    _name = name;
    _imageUrl = imageUrl;
    _uniqueIdentifier = uniqueIdentifier;
    _isNew = isNew;
    _appOrder = appOrder;
    _services = services;
}

  CategoryDetails.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _imageUrl = json['imageUrl'];
    _uniqueIdentifier = json['uniqueIdentifier'];
    _isNew = json['isNew'];
    _appOrder = json['appOrder'];
    if (json['services'] != null) {
      _services = [];
      json['services'].forEach((v) {
        _services?.add(Services.fromJson(v));
      });
    }
  }
  num? _id;
  String? _name;
  String? _imageUrl;
  String? _uniqueIdentifier;
  bool? _isNew;
  num? _appOrder;
  List<Services>? _services;

  num? get id => _id;
  String? get name => _name;
  String? get imageUrl => _imageUrl;
  String? get uniqueIdentifier => _uniqueIdentifier;
  bool? get isNew => _isNew;
  num? get appOrder => _appOrder;
  List<Services>? get services => _services;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['imageUrl'] = _imageUrl;
    map['uniqueIdentifier'] = _uniqueIdentifier;
    map['isNew'] = _isNew;
    map['appOrder'] = _appOrder;
    if (_services != null) {
      map['services'] = _services?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Services {
  Services({
      num? id, 
      String? url, 
      String? uniqueIdentifier, 
      String? service, 
      String? status, 
      String? labelName, 
      String? labelMaxLength, 
      String? labelMinLength, 
      String? labelSample, 
      String? labelPrefix, 
      String? instructions, 
      bool? fixedlabelSize, 
      bool? priceInput,
    String? priceRange,
      String? notificationUrl, 
      num? minValue, 
      num? maxValue, 
      String? icon, 
      num? categoryId, 
      String? serviceCategoryName, 
      bool? webView, 
      bool? isNew, 
      num? appOrder, 
      bool? isSmsMode,
    bool? ticketStatus,
  }){
    _id = id;
    _url = url;
    _uniqueIdentifier = uniqueIdentifier;
    _service = service;
    _status = status;
    _labelName = labelName;
    _labelMaxLength = labelMaxLength;
    _labelMinLength = labelMinLength;
    _labelSample = labelSample;
    _labelPrefix = labelPrefix;
    _instructions = instructions;
    _fixedlabelSize = fixedlabelSize;
    _priceInput = priceInput;
    _priceRange=priceRange;
    _notificationUrl = notificationUrl;
    _minValue = minValue;
    _maxValue = maxValue;
    _icon = icon;
    _categoryId = categoryId;
    _serviceCategoryName = serviceCategoryName;
    _webView = webView;
    _isNew = isNew;
    _appOrder = appOrder;
    _isSmsMode = isSmsMode;
    _ticketStatus = ticketStatus;
}

  Services.fromJson(dynamic json) {
    _id = json['id'];
    _url = json['url'];
    _uniqueIdentifier = json['uniqueIdentifier'];
    _service = json['service'];
    _status = json['status'];
    _labelName = json['labelName'];
    _labelMaxLength = json['labelMaxLength'];
    _labelMinLength = json['labelMinLength'];
    _labelSample = json['labelSample'];
    _labelPrefix = json['labelPrefix'];
    _instructions = json['instructions'];
    _fixedlabelSize = json['fixedlabelSize'];
    _priceInput = json['priceInput'];
    _priceRange = json['priceRange'];
    _notificationUrl = json['notificationUrl'];
    _minValue = json['minValue'];
    _maxValue = json['maxValue'];
    _icon = json['icon'];
    _categoryId = json['categoryId'];
    _serviceCategoryName = json['serviceCategoryName'];
    _webView = json['webView'];
    _isNew = json['isNew'];
    _appOrder = json['appOrder'];
    _isSmsMode = json['isSmsMode'];
    _ticketStatus = json['ticketStatus'];
  }
  num? _id;
  String? _url;
  String? _uniqueIdentifier;
  String? _service;
  String? _status;
  String? _labelName;
  String? _labelMaxLength;
  String? _labelMinLength;
  String? _labelSample;
  String? _labelPrefix;
  String? _instructions;
  bool? _fixedlabelSize;
  bool? _priceInput;
  String? _priceRange;
  String? _notificationUrl;
  num? _minValue;
  num? _maxValue;
  String? _icon;
  num? _categoryId;
  String? _serviceCategoryName;
  bool? _webView;
  bool? _isNew;
  num? _appOrder;
  bool? _isSmsMode;
  bool? _ticketStatus;

  num? get id => _id;
  String? get url => _url;
  String? get uniqueIdentifier => _uniqueIdentifier;
  String? get service => _service;
  String? get status => _status;
  String? get labelName => _labelName;
  String? get labelMaxLength => _labelMaxLength;
  String? get labelMinLength => _labelMinLength;
  String? get labelSample => _labelSample;
  String? get labelPrefix => _labelPrefix;
  String? get instructions => _instructions;
  bool? get fixedlabelSize => _fixedlabelSize;
  bool? get priceInput => _priceInput;
  String? get priceRange => _priceRange;
  String? get notificationUrl => _notificationUrl;
  num? get minValue => _minValue;
  num? get maxValue => _maxValue;
  String? get icon => _icon;
  num? get categoryId => _categoryId;
  String? get serviceCategoryName => _serviceCategoryName;
  bool? get webView => _webView;
  bool? get isNew => _isNew;
  num? get appOrder => _appOrder;
  bool? get isSmsMode => _isSmsMode;
  bool? get ticketStatus => _ticketStatus;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['url'] = _url;
    map['uniqueIdentifier'] = _uniqueIdentifier;
    map['service'] = _service;
    map['status'] = _status;
    map['labelName'] = _labelName;
    map['labelMaxLength'] = _labelMaxLength;
    map['labelMinLength'] = _labelMinLength;
    map['labelSample'] = _labelSample;
    map['labelPrefix'] = _labelPrefix;
    map['instructions'] = _instructions;
    map['fixedlabelSize'] = _fixedlabelSize;
    map['priceInput'] = _priceInput;
    map['priceRange'] = _priceRange;
    map['notificationUrl'] = _notificationUrl;
    map['minValue'] = _minValue;
    map['maxValue'] = _maxValue;
    map['icon'] = _icon;
    map['categoryId'] = _categoryId;
    map['serviceCategoryName'] = _serviceCategoryName;
    map['webView'] = _webView;
    map['isNew'] = _isNew;
    map['appOrder'] = _appOrder;
    map['isSmsMode'] = _isSmsMode;
    map['ticketStatus'] = _ticketStatus;
    return map;
  }

}
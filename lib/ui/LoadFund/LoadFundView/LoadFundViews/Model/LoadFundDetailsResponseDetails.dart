class LoadFundDetailsResponseDetails {
  LoadFundDetailsResponseDetails({
      this.id, 
      this.url, 
      this.uniqueIdentifier, 
      this.service, 
      this.status, 
      this.labelName, 
      this.labelMaxLength, 
      this.labelMinLength, 
      this.labelSample, 
      this.labelPrefix, 
      this.instructions,
      this.fixedlabelSize, 
      this.priceInput, 
      this.notificationUrl, 
      this.minValue, 
      this.maxValue, 
      this.icon, 
      this.categoryId, 
      this.serviceCategoryName, 
      this.webView, 
      this.isNew, 
      this.appOrder, 
      this.isSmsMode,});

  LoadFundDetailsResponseDetails.fromJson(dynamic json) {
    id = json['id'];
    url = json['url'];
    uniqueIdentifier = json['uniqueIdentifier'];
    service = json['service'];
    status = json['status'];
    labelName = json['labelName'];
    labelMaxLength = json['labelMaxLength'];
    labelMinLength = json['labelMinLength'];
    labelSample = json['labelSample'];
    labelPrefix = json['labelPrefix'];
    instructions = json['instructions'];
    fixedlabelSize = json['fixedlabelSize'];
    priceInput = json['priceInput'];
    notificationUrl = json['notificationUrl'];
    minValue = json['minValue'];
    maxValue = json['maxValue'];
    icon = json['icon'];
    categoryId = json['categoryId'];
    serviceCategoryName = json['serviceCategoryName'];
    webView = json['webView'];
    isNew = json['isNew'];
    appOrder = json['appOrder'];
    isSmsMode = json['isSmsMode'];
  }
  int? id;
  String? url;
  String? uniqueIdentifier;
  String? service;
  String? status;
  String? labelName;
  String? labelMaxLength;
  String? labelMinLength;
  String? labelSample;
  String? labelPrefix;
  String? instructions;
  bool? fixedlabelSize;
  bool? priceInput;
  String? notificationUrl;
  double? minValue;
  double? maxValue;
  String? icon;
  int? categoryId;
  String? serviceCategoryName;
  bool? webView;
  bool? isNew;
  int? appOrder;
  bool? isSmsMode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['url'] = url;
    map['uniqueIdentifier'] = uniqueIdentifier;
    map['service'] = service;
    map['status'] = status;
    map['labelName'] = labelName;
    map['labelMaxLength'] = labelMaxLength;
    map['labelMinLength'] = labelMinLength;
    map['labelSample'] = labelSample;
    map['labelPrefix'] = labelPrefix;
    map['instructions'] = instructions;
    map['fixedlabelSize'] = fixedlabelSize;
    map['priceInput'] = priceInput;
    map['notificationUrl'] = notificationUrl;
    map['minValue'] = minValue;
    map['maxValue'] = maxValue;
    map['icon'] = icon;
    map['categoryId'] = categoryId;
    map['serviceCategoryName'] = serviceCategoryName;
    map['webView'] = webView;
    map['isNew'] = isNew;
    map['appOrder'] = appOrder;
    map['isSmsMode'] = isSmsMode;
    return map;
  }

}
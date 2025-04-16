class RemittanceServices {
  RemittanceServices({
      this.id, 
      this.url, 
      this.uniqueIdentifier, 
      this.service, 
      this.status, 
      this.labelName, 
      this.labelSize, 
      this.labelSample, 
      this.labelPrefix, 
      this.instructions, 
      this.fixedlabelSize, 
      this.priceInput, 
      this.priceRange, 
      this.notificationUrl, 
      this.minValue, 
      this.maxValue, 
      this.icon, 
      this.categoryId, 
      this.serviceCategoryName, 
      this.webView, 
      this.isNew, 
      this.appOrder, 
      this.isSmsMode, 
      this.ticketStatus,});

  RemittanceServices.fromJson(dynamic json) {
    id = json['id'];
    url = json['url'];
    uniqueIdentifier = json['uniqueIdentifier'];
    service = json['service'];
    status = json['status'];
    labelName = json['labelName'];
    labelSize = json['labelSize'];
    labelSample = json['labelSample'];
    labelPrefix = json['labelPrefix'];
    instructions = json['instructions'];
    fixedlabelSize = json['fixedlabelSize'];
    priceInput = json['priceInput'];
    priceRange = json['priceRange'];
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
    ticketStatus = json['ticketStatus'];
  }
  int? id;
  String? url;
  String? uniqueIdentifier;
  String? service;
  String? status;
  String? labelName;
  String? labelSize;
  String? labelSample;
  String? labelPrefix;
  String? instructions;
  bool? fixedlabelSize;
  bool? priceInput;
  String? priceRange;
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
  bool? ticketStatus;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['url'] = url;
    map['uniqueIdentifier'] = uniqueIdentifier;
    map['service'] = service;
    map['status'] = status;
    map['labelName'] = labelName;
    map['labelSize'] = labelSize;
    map['labelSample'] = labelSample;
    map['labelPrefix'] = labelPrefix;
    map['instructions'] = instructions;
    map['fixedlabelSize'] = fixedlabelSize;
    map['priceInput'] = priceInput;
    map['priceRange'] = priceRange;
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
    map['ticketStatus'] = ticketStatus;
    return map;
  }

}
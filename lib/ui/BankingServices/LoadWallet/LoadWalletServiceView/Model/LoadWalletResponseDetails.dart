class LoadWalletResponseDetails {
  LoadWalletResponseDetails({
      this.id, 
      this.name, 
      this.descOneFieldName, 
      this.descOneFieldType, 
      this.descOneFixedLength, 
      this.descOneLength, 
      this.descOneMinLength, 
      this.descOneMaxLength, 
      this.descTwoFieldName, 
      this.descTwoFieldType, 
      this.descTwoFixedLength, 
      this.descTwoLength, 
      this.descTwoMinLength, 
      this.descTwoMaxLength, 
      this.icon, 
      this.accountHead, 
      this.accountNumber, 
      this.minAmount, 
      this.maxAmount, 
      this.status,});

  LoadWalletResponseDetails.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    descOneFieldName = json['descOneFieldName'];
    descOneFieldType = json['descOneFieldType'];
    descOneFixedLength = json['descOneFixedLength'];
    descOneLength = json['descOneLength'];
    descOneMinLength = json['descOneMinLength'];
    descOneMaxLength = json['descOneMaxLength'];
    descTwoFieldName = json['descTwoFieldName'];
    descTwoFieldType = json['descTwoFieldType'];
    descTwoFixedLength = json['descTwoFixedLength'];
    descTwoLength = json['descTwoLength'];
    descTwoMinLength = json['descTwoMinLength'];
    descTwoMaxLength = json['descTwoMaxLength'];
    icon = json['icon'];
    accountHead = json['accountHead'];
    accountNumber = json['accountNumber'];
    minAmount = json['minAmount'];
    maxAmount = json['maxAmount'];
    status = json['status'];
  }
  int? id;
  String? name;
  String? descOneFieldName;
  String? descOneFieldType;
  bool? descOneFixedLength;
  dynamic descOneLength;
  int? descOneMinLength;
  int? descOneMaxLength;
  String? descTwoFieldName;
  String? descTwoFieldType;
  bool? descTwoFixedLength;
  dynamic descTwoLength;
  int? descTwoMinLength;
  int? descTwoMaxLength;
  String? icon;
  String? accountHead;
  String? accountNumber;
  double? minAmount;
  dynamic maxAmount;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['descOneFieldName'] = descOneFieldName;
    map['descOneFieldType'] = descOneFieldType;
    map['descOneFixedLength'] = descOneFixedLength;
    map['descOneLength'] = descOneLength;
    map['descOneMinLength'] = descOneMinLength;
    map['descOneMaxLength'] = descOneMaxLength;
    map['descTwoFieldName'] = descTwoFieldName;
    map['descTwoFieldType'] = descTwoFieldType;
    map['descTwoFixedLength'] = descTwoFixedLength;
    map['descTwoLength'] = descTwoLength;
    map['descTwoMinLength'] = descTwoMinLength;
    map['descTwoMaxLength'] = descTwoMaxLength;
    map['icon'] = icon;
    map['accountHead'] = accountHead;
    map['accountNumber'] = accountNumber;
    map['minAmount'] = minAmount;
    map['maxAmount'] = maxAmount;
    map['status'] = status;
    return map;
  }

}
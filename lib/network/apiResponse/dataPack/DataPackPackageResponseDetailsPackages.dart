class DataPackPackageResponseDetailsPackages {
  DataPackPackageResponseDetailsPackages({
      this.code, 
      this.name, 
      this.description, 
      this.validity, 
      this.amount, 
      this.category, 
      this.subscriberType, 
      this.imagePath,});

  DataPackPackageResponseDetailsPackages.fromJson(dynamic json) {
    code = json['code'];
    name = json['name'];
    description = json['description'];
    validity = json['validity'];
    amount = json['amount'];
    category = json['category'];
    subscriberType = json['subscriberType'];
    imagePath = json['imagePath'];
  }
  String? code;
  String? name;
  String? description;
  String? validity;
  double? amount;
  String? category;
  dynamic subscriberType;
  String? imagePath;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['name'] = name;
    map['description'] = description;
    map['validity'] = validity;
    map['amount'] = amount;
    map['category'] = category;
    map['subscriberType'] = subscriberType;
    map['imagePath'] = imagePath;
    return map;
  }

}
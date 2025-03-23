class BrokerListResponseDetails {
  BrokerListResponseDetails({
      this.code, 
      this.name, 
      this.logo,});

  BrokerListResponseDetails.fromJson(dynamic json) {
    code = json['code'];
    name = json['name'];
    logo = json['logo'];
  }
  String? code;
  String? name;
  dynamic logo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['name'] = name;
    map['logo'] = logo;
    return map;
  }

}
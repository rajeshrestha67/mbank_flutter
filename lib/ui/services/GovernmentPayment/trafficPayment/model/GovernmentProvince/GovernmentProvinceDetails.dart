class GovernmentProvinceDetails {
  GovernmentProvinceDetails({
      this.name, 
      this.code, 
      this.isDistrict,});

  GovernmentProvinceDetails.fromJson(dynamic json) {
    name = json['name'];
    code = json['code'];
    isDistrict = json['isDistrict'];
  }
  String? name;
  String? code;
  bool? isDistrict;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['code'] = code;
    map['isDistrict'] = isDistrict;
    return map;
  }

}
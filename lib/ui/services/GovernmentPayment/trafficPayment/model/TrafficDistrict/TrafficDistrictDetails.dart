class TrafficDistrictDetails {
  TrafficDistrictDetails({
      this.display, 
      this.value, 
      this.provinceId,});

  TrafficDistrictDetails.fromJson(dynamic json) {
    display = json['display'];
    value = json['value'];
    provinceId = json['provinceId'];
  }
  String? display;
  String? value;
  String? provinceId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['display'] = display;
    map['value'] = value;
    map['provinceId'] = provinceId;
    return map;
  }

}
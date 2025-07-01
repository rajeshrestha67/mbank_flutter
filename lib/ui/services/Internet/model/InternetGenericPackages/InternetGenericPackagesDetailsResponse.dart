class InternetGenericPackagesDetailsResponse {
  InternetGenericPackagesDetailsResponse({
      this.label, 
      this.value,});

  InternetGenericPackagesDetailsResponse.fromJson(dynamic json) {
    label = json['label'];
    value = json['value'];
  }
  String? label;
  String? value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['label'] = label;
    map['value'] = value;
    return map;
  }

}
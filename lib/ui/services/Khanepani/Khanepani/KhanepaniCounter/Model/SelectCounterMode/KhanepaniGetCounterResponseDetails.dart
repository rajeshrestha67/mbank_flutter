class KhanepaniGetCounterResponseDetails {
  KhanepaniGetCounterResponseDetails({
      this.name, 
      this.value,});

  KhanepaniGetCounterResponseDetails.fromJson(dynamic json) {
    name = json['name'];
    value = json['value'];
  }
  String? name;
  String? value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['value'] = value;
    return map;
  }

}
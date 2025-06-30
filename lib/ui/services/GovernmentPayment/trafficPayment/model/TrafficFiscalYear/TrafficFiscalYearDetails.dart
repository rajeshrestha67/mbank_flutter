class TrafficFiscalYearDetails {
  TrafficFiscalYearDetails({
      this.display, 
      this.value,});

  TrafficFiscalYearDetails.fromJson(dynamic json) {
    display = json['display'];
    value = json['value'];
  }
  String? display;
  String? value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['display'] = display;
    map['value'] = value;
    return map;
  }

}
/// color : "red"
/// value : "#f00"

class TestJson {
  TestJson({
      String? color, 
      String? value,}){
    _color = color;
    _value = value;
}

  TestJson.fromJson(dynamic json) {
    _color = json['color'];
    _value = json['value'];
  }
  String? _color;
  String? _value;
TestJson copyWith({  String? color,
  String? value,
}) => TestJson(  color: color ?? _color,
  value: value ?? _value,
);
  String? get color => _color;
  String? get value => _value;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['color'] = _color;
    map['value'] = _value;
    return map;
  }

}
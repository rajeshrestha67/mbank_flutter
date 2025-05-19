import 'CableCarResponseDataValues.dart';

class CableCarResponseData {
  CableCarResponseData({
      this.key, 
      this.values,});

  CableCarResponseData.fromJson(dynamic json) {
    key = json['key'];
    if (json['values'] != null) {
      values = [];
      json['values'].forEach((v) {
        values?.add(CableCarResponseDataValues.fromJson(v));
      });
    }
  }
  String? key;
  List<CableCarResponseDataValues>? values;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['key'] = key;
    if (values != null) {
      map['values'] = values?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}
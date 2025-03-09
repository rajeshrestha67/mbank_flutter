import 'package:flutter/src/widgets/framework.dart';

class SelectMonthModelPojo {
  String? id;
  String? name;

  SelectMonthModelPojo(
      {this.id, this.name});

  SelectMonthModelPojo.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }

  static Future<List<Map<String, dynamic>>> getMonthAsJson() async {
    return [
      {"id": "1", "name": "बैशाख"},
      {"id": "2", "name": "जेठ"},
      {"id": "3", "name": "असार"},
      {"id": "4", "name": "श्रावण"},
      {"id": "5", "name": "भदौ"},
      {"id": "6", "name": "आश्विन"},
      {"id": "7", "name": "कार्तिक"},
      {"id": "8", "name": "मंसिर"},
      {"id": "9", "name": "पुष"},
      {"id": "10", "name": "माघ"},
      {"id": "11", "name": "फाल्गुन"},
      {"id": "12", "name": "चैत्र"},
    ];
  }
}
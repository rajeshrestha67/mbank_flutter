import 'RemittanceServices.dart';

class RemittanceServiceProviderDetails {
  RemittanceServiceProviderDetails({
      this.id, 
      this.name, 
      this.imageUrl, 
      this.uniqueIdentifier, 
      this.isNew, 
      this.appOrder, 
      this.services,});

  RemittanceServiceProviderDetails.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    imageUrl = json['imageUrl'];
    uniqueIdentifier = json['uniqueIdentifier'];
    isNew = json['isNew'];
    appOrder = json['appOrder'];
    if (json['services'] != null) {
      services = [];
      json['services'].forEach((v) {
        services?.add(RemittanceServices.fromJson(v));
      });
    }
  }
  int? id;
  String? name;
  String? imageUrl;
  String? uniqueIdentifier;
  bool? isNew;
  int? appOrder;
  List<RemittanceServices>? services;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['imageUrl'] = imageUrl;
    map['uniqueIdentifier'] = uniqueIdentifier;
    map['isNew'] = isNew;
    map['appOrder'] = appOrder;
    if (services != null) {
      map['services'] = services?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}
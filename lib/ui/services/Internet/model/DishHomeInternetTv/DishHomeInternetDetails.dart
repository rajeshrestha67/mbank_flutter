import 'DishHomeInternetDetailsHashResponse.dart';
import 'DishHomeInternetDetailsHashMapResponse.dart';

class DishHomeInternetDetails {
  DishHomeInternetDetails({
      this.hashResponse, 
      this.packages, 
      this.currentPackages, 
      this.hashMapResponse, 
      this.response,});

  DishHomeInternetDetails.fromJson(dynamic json) {
    hashResponse = json['hashResponse'] != null ? DishHomeInternetDetailsHashResponse.fromJson(json['hashResponse']) : null;
    packages = json['packages'];
    currentPackages = json['currentPackages'];
    hashMapResponse = json['hashMapResponse'] != null ? DishHomeInternetDetailsHashMapResponse.fromJson(json['hashMapResponse']) : null;
    response = json['response'];
  }
  DishHomeInternetDetailsHashResponse? hashResponse;
  dynamic packages;
  dynamic currentPackages;
  DishHomeInternetDetailsHashMapResponse? hashMapResponse;
  dynamic response;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (hashResponse != null) {
      map['hashResponse'] = hashResponse?.toJson();
    }
    map['packages'] = packages;
    map['currentPackages'] = currentPackages;
    if (hashMapResponse != null) {
      map['hashMapResponse'] = hashMapResponse?.toJson();
    }
    map['response'] = response;
    return map;
  }

}
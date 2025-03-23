import 'DataPackHashResponse.dart';
import 'DataPackPackages.dart';

class DataPackPackageResponseDetails {
  DataPackPackageResponseDetails({
      this.hashResponse, 
      this.packages,});

  DataPackPackageResponseDetails.fromJson(dynamic json) {
    hashResponse = json['hashResponse'] != null ? DataPackHashResponse.fromJson(json['hashResponse']) : null;
    if (json['packages'] != null) {
      packages = [];
      json['packages'].forEach((v) {
        packages?.add(DataPackPackages.fromJson(v));
      });
    }
  }
  DataPackHashResponse? hashResponse;
  List<DataPackPackages>? packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (hashResponse != null) {
      map['hashResponse'] = hashResponse?.toJson();
    }
    if (packages != null) {
      map['packages'] = packages?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}
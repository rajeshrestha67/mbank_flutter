import 'DataPackPackageResponseDetailsHashResponse.dart';
import 'DataPackPackageResponseDetailsPackages.dart';

class DataPackPackageResponseDetails {
  DataPackPackageResponseDetails({
      this.hashResponse, 
      this.packages,});

  DataPackPackageResponseDetails.fromJson(dynamic json) {
    hashResponse = json['hashResponse'] != null ? DataPackPackageResponseDetailsHashResponse.fromJson(json['hashResponse']) : null;
    if (json['packages'] != null) {
      packages = [];
      json['packages'].forEach((v) {
        packages?.add(DataPackPackageResponseDetailsPackages.fromJson(v));
      });
    }
  }
  DataPackPackageResponseDetailsHashResponse? hashResponse;
  List<DataPackPackageResponseDetailsPackages>? packages;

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
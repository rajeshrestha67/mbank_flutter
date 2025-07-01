import 'InternetGenericPackagesHashResponse.dart';
import 'InternetGenericPackages.dart';
import 'InternetGenericPackageHashMapResponse.dart';
import 'InternetGenericPackagesDetailsResponse.dart';

class InternetGenericPackagesDetails {
  InternetGenericPackagesDetails({
    this.hashResponse,
    this.packages,
    this.currentPackages,
    this.hashMapResponse,
    this.response,
    this.hashMapedResponse
  });


  // TrafficBillDetails.fromJson(Map<String, dynamic> json) {
  //   final rawHash = json['hashResponse'];
  //
  //   if (rawHash is Map<String, dynamic>) {
  //     hashResponse = TrafficBillHashResponse.fromJson(rawHash);
  //
  //     hashMapResponse = rawHash.map((key, value) =>
  //         MapEntry(key.toString(), value.toString()));
  //   }
  // }

  InternetGenericPackagesHashResponse? hashResponse;
  List<InternetGenericPackages>? packages;
  dynamic currentPackages;
  InternetGenericPackageHashMapResponse? hashMapResponse;
  List<InternetGenericPackagesDetailsResponse>? response;
  Map<String, String>? hashMapedResponse;

  InternetGenericPackagesDetails.fromJson(dynamic json) {
    hashResponse = json['hashResponse'] != null ? InternetGenericPackagesHashResponse.fromJson(json['hashResponse']) : null;
    if (json['packages'] != null) {
      packages = [];
      json['packages'].forEach((v) {
        packages?.add(InternetGenericPackages.fromJson(v));
      });
    }
    currentPackages = json['currentPackages'];
    if (json['response'] != null) {
      response = [];
      json['response'].forEach((v) {
        response?.add(InternetGenericPackagesDetailsResponse.fromJson(v));
      });
    }
    // hashMapResponse = json['hashMapResponse'] != null ? InternetGenericPackageHashMapResponse.fromJson(json['hashMapResponse']) : null;
    final rawHash = json['hashMapResponse'];
    if (rawHash is Map<String, dynamic>) {
      hashMapResponse = InternetGenericPackageHashMapResponse.fromJson(rawHash);
      hashMapedResponse = rawHash.map((key, value) =>
          MapEntry(key.toString(), value.toString()));
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (hashResponse != null) {
      map['hashResponse'] = hashResponse?.toJson();
    }
    if (packages != null) {
      map['packages'] = packages?.map((v) => v.toJson()).toList();
    }
    map['currentPackages'] = currentPackages;
    if (hashMapResponse != null) {
      map['hashMapResponse'] = hashMapResponse?.toJson();
    }
    if (response != null) {
      map['response'] = response?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

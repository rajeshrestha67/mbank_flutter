import 'InternetGeneralHashResponse.dart';
import 'InternetGeneralPackages.dart';

class InternetGeneralResponseDetails {
  InternetGeneralResponseDetails({
      this.hashResponse, 
      this.packages, 
      this.currentPackages, 
      this.hashMapResponse,
      this.hashMapedResponse,
      this.response,});

  InternetGeneralResponseDetails.fromJson(dynamic json) {
    if (json['packages'] != null) {
      packages = [];
      json['packages'].forEach((v) {
        packages?.add(InternetGeneralPackages.fromJson(v));
      });
    }
    currentPackages = json['currentPackages'];
    hashMapResponse = json['hashMapResponse'];
    response = json['response'];
    // hashResponse = json['hashResponse'] != null ? InternetGeneralHashResponse.fromJson(json['hashResponse']) : null;

    final rawHash = json['hashResponse'];
    if (rawHash is Map<String, dynamic>) {
      hashResponse = InternetGeneralHashResponse.fromJson(rawHash);
      hashMapedResponse = rawHash.map((key, value) =>
          MapEntry(key.toString(), value.toString()));
    }
  }
  InternetGeneralHashResponse? hashResponse;
  List<InternetGeneralPackages>? packages;
  Map<String, String>? hashMapedResponse;
  dynamic currentPackages;
  dynamic hashMapResponse;
  dynamic response;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (hashResponse != null) {
      map['hashResponse'] = hashResponse?.toJson();
    }
    if (packages != null) {
      map['packages'] = packages?.map((v) => v.toJson()).toList();
    }
    map['currentPackages'] = currentPackages;
    map['hashMapResponse'] = hashMapResponse;
    map['response'] = response;
    return map;
  }

}
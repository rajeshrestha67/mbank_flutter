import 'InsuranceGenericDetailHashResponse.dart';
import 'InsuranceGenericDetailHashMapResponse.dart';
import 'InsuranceGenericDetailParams.dart';

class InsuranceGenericDetails {
  InsuranceGenericDetails({
      this.hashResponse, 
      this.hashMapResponse, 
      this.params,
    this.hashMapedResponse
  });

  InsuranceGenericDetails.fromJson(dynamic json) {
    // hashResponse = json['hashResponse'] != null ? InsuranceGenericDetailHashResponse.fromJson(json['hashResponse']) : null;
    hashMapResponse = json['hashMapResponse'] != null ? InsuranceGenericDetailHashMapResponse.fromJson(json['hashMapResponse']) : null;
    if (json['params'] != null) {
      params = [];
      json['params'].forEach((v) {
        params?.add(InsuranceGenericDetailParams.fromJson(v));
      });
    }
    final rawHash = json['hashResponse'];
    if (rawHash is Map<String, dynamic>) {
      hashResponse = InsuranceGenericDetailHashResponse.fromJson(rawHash);
      hashMapedResponse = rawHash.map((key, value) =>
          MapEntry(key.toString(), value.toString()));
    }
  }
  InsuranceGenericDetailHashResponse? hashResponse;
  InsuranceGenericDetailHashMapResponse? hashMapResponse;
  List<InsuranceGenericDetailParams>? params;
  Map<String, String>? hashMapedResponse;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (hashResponse != null) {
      map['hashResponse'] = hashResponse?.toJson();
    }
    if (hashMapResponse != null) {
      map['hashMapResponse'] = hashMapResponse?.toJson();
    }
    if (params != null) {
      map['params'] = params?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}
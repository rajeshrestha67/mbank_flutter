import 'CableCarResponseData.dart';
import 'CableCarDetailsHashResponse.dart';

class CableCarDetails {
  CableCarDetails({
      this.responseCode, 
      this.responseDescription, 
      this.searchId, 
      this.responseData, 
      this.hashResponse,});

  CableCarDetails.fromJson(dynamic json) {
    responseCode = json['responseCode'];
    responseDescription = json['responseDescription'];
    searchId = json['searchId'];
    if (json['responseData'] != null) {
      responseData = [];
      json['responseData'].forEach((v) {
        responseData?.add(CableCarResponseData.fromJson(v));
      });
    }
    hashResponse = json['hashResponse'] != null ? CableCarDetailsHashResponse.fromJson(json['hashResponse']) : null;
  }
  String? responseCode;
  String? responseDescription;
  String? searchId;
  List<CableCarResponseData>? responseData;
  CableCarDetailsHashResponse? hashResponse;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['responseCode'] = responseCode;
    map['responseDescription'] = responseDescription;
    map['searchId'] = searchId;
    if (responseData != null) {
      map['responseData'] = responseData?.map((v) => v.toJson()).toList();
    }
    if (hashResponse != null) {
      map['hashResponse'] = hashResponse?.toJson();
    }
    return map;
  }

}
import 'CoopContactResponseDetail.dart';

/// status : "Success"
/// code : "M0000"
/// message : "Contact Details Fetched Successfully"
/// details : null
/// detail : {"id":16,"created":null,"lastModified":null,"version":7,"contactNumber":"01-4313058","facebookUrl":"https://www.facebook.com/chandragiricoop/?ref=page_internal","registerUrl":null,"email":"saccoschandragiri@gmail.com","web":"https://www.chandragiri.coop.np/","address":"Chandragiri, Thankot","bankId":19,"bankName":"Chandragiri Savings and Credit Cooperative Ltd.","ibankHost":"https://chandragiri.mbanktech.com","ibankingPrimaryColor":"#0ba658","ibankingSecondaryColor":"#f78136","ibankingTertiaryColor":null,"new":false}

class CoopContactResponse {
  CoopContactResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,});

  CoopContactResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'];
    detail = json['detail'] != null ? CoopContactResponseDetail.fromJson(json['detail']) : null;
  }
  String? status;
  String? code;
  String? message;
  dynamic details;
  CoopContactResponseDetail? detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    map['details'] = details;
    if (detail != null) {
      map['detail'] = detail?.toJson();
    }
    return map;
  }

}


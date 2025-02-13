class AccountValidationApiResponse {
  AccountValidationApiResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  AccountValidationApiResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'];
    detail = json['detail'] != null ? AccountValidationDetails.fromJson(json['detail']) : null;
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  dynamic details;
  AccountValidationDetails? detail;
  dynamic packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    map['details'] = details;
    if (detail != null) {
      map['detail'] = detail?.toJson();
    }
    map['packages'] = packages;
    return map;
  }

}

class AccountValidationDetails {
  AccountValidationDetails({
      this.status, 
      this.message, 
      this.matchPercentage,});

  AccountValidationDetails.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    matchPercentage = json['matchPercentage'];
  }
  String? status;
  String? message;
  double? matchPercentage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    map['matchPercentage'] = matchPercentage;
    return map;
  }

}
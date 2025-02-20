class OtpRequestResponse {
  OtpRequestResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  OtpRequestResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'];
    detail = json['detail'] != null ? Detail.fromJson(json['detail']) : null;
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  dynamic details;
  Detail? detail;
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

class Detail {
  Detail({
      this.otpRequired,});

  Detail.fromJson(dynamic json) {
    otpRequired = json['otpRequired'];
  }
  bool? otpRequired;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['otpRequired'] = otpRequired;
    return map;
  }

}
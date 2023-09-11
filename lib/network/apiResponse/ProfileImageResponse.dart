

class ProfileImageResponse {
  ProfileImageResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,});

  ProfileImageResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'];
    detail = json['detail'];
  }
  String? status;
  String? code;
  String? message;
  dynamic details;
  String? detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    map['details'] = details;
    map['detail'] = detail;
    return map;
  }

}
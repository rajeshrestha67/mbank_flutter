class NeaCountersResponse {
  NeaCountersResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  NeaCountersResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(NeaCountersDetails.fromJson(v));
      });
    }
    detail = json['detail'];
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  List<NeaCountersDetails>? details;
  dynamic detail;
  dynamic packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (details != null) {
      map['details'] = details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = detail;
    map['packages'] = packages;
    return map;
  }

}

class NeaCountersDetails {
  NeaCountersDetails({
      this.id, 
      this.officeCode, 
      this.office, 
      this.status,});

  NeaCountersDetails.fromJson(dynamic json) {
    id = json['id'];
    officeCode = json['officeCode'];
    office = json['office'];
    status = json['status'];
  }
  int? id;
  String? officeCode;
  String? office;
  dynamic status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['officeCode'] = officeCode;
    map['office'] = office;
    map['status'] = status;
    return map;
  }

}
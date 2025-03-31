class AirlinesNationalityResponse {
  AirlinesNationalityResponse({
      this.responseStatus, 
      this.message, 
      this.refresh, 
      this.detail, 
      this.details, 
      this.status,});

  AirlinesNationalityResponse.fromJson(dynamic json) {
    responseStatus = json['responseStatus'];
    message = json['message'];
    refresh = json['refresh'];
    if (json['detail'] != null) {
      detail = [];
      json['detail'].forEach((v) {
        detail?.add(AirlinesNationalityDetails.fromJson(v));
      });
    }
    details = json['details'];
    status = json['status'];
  }
  String? responseStatus;
  String? message;
  dynamic refresh;
  List<AirlinesNationalityDetails>? detail;
  dynamic details;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['responseStatus'] = responseStatus;
    map['message'] = message;
    map['refresh'] = refresh;
    if (detail != null) {
      map['detail'] = detail?.map((v) => v.toJson()).toList();
    }
    map['details'] = details;
    map['status'] = status;
    return map;
  }

}

class AirlinesNationalityDetails {
  AirlinesNationalityDetails({
      this.nationalityName, 
      this.nationalityCode,});

  AirlinesNationalityDetails.fromJson(dynamic json) {
    nationalityName = json['nationalityName'];
    nationalityCode = json['nationalityCode'];
  }
  String? nationalityName;
  String? nationalityCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['nationalityName'] = nationalityName;
    map['nationalityCode'] = nationalityCode;
    return map;
  }

}
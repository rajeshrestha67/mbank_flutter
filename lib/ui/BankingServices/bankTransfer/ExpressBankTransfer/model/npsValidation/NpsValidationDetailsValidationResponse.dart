class NpsValidationDetailsValidationResponse {
  NpsValidationDetailsValidationResponse({
      this.status, 
      this.message, 
      this.matchPercentage,});

  NpsValidationDetailsValidationResponse.fromJson(dynamic json) {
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
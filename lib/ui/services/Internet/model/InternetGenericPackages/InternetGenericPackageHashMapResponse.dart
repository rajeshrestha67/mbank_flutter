class InternetGenericPackageHashMapResponse {
  InternetGenericPackageHashMapResponse({
      this.sessionId, 
      this.status,});

  InternetGenericPackageHashMapResponse.fromJson(dynamic json) {
    sessionId = json['session_id'];
    status = json['status'];
  }
  String? sessionId;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['session_id'] = sessionId;
    map['status'] = status;
    return map;
  }

}
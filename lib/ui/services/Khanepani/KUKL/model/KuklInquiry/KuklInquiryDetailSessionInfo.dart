class KuklInquiryDetailSessionInfo {
  KuklInquiryDetailSessionInfo({
      this.sessionRequestId, 
      this.sessionAuthenticationSignature,});

  KuklInquiryDetailSessionInfo.fromJson(dynamic json) {
    sessionRequestId = json['sessionRequestId'];
    sessionAuthenticationSignature = json['sessionAuthenticationSignature'];
  }
  String? sessionRequestId;
  String? sessionAuthenticationSignature;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['sessionRequestId'] = sessionRequestId;
    map['sessionAuthenticationSignature'] = sessionAuthenticationSignature;
    return map;
  }

}
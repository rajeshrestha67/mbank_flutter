class InsuranceGenericDetailHashResponse {
  InsuranceGenericDetailHashResponse({
      this.amount, 
      this.resultMessage, 
      this.sessionId, 
      this.session_Id,
      this.status,});

  InsuranceGenericDetailHashResponse.fromJson(dynamic json) {
    amount = json['amount'];
    resultMessage = json['Result Message'];
    sessionId = json['session_id'];
    sessionId = json['sessionId'];
    status = json['status'];
  }
  String? amount;
  String? resultMessage;
  String? sessionId;
  String? session_Id;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['amount'] = amount;
    map['Result Message'] = resultMessage;
    map['session_id'] = session_Id;
    map['sessionId'] = sessionId;
    map['status'] = status;
    return map;
  }

}
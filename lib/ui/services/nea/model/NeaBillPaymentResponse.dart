class NeaBillPaymentResponse {
  NeaBillPaymentResponse({
      this.status, 
      this.message, 
      this.transactionIdentifier,});

  NeaBillPaymentResponse.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    transactionIdentifier = json['transactionIdentifier'];
  }
  String? status;
  String? message;
  String? transactionIdentifier;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['message'] = message;
    map['transactionIdentifier'] = transactionIdentifier;
    return map;
  }

}
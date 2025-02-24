class DefaultResponse {
  DefaultResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,
    this.transactionIdentifier,
    this.detail_CustomerName,
    this.detail_ValidationIdentifier,
    this.details_TransactionIdentifier
  });

  DefaultResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'];
    detail = json['detail'];
    detail_CustomerName = json['detail.customerName'];
    transactionIdentifier = json['transactionIdentifier'];
    details_TransactionIdentifier = json['details']?['transactionIdentifier'];
    detail_ValidationIdentifier = json['detail']?['validationIdentifier'];

  }
  String? status;
  String? code;
  String? message;
  String? detail_CustomerName;
  String? transactionIdentifier;
  String? details_TransactionIdentifier;
  String? detail_ValidationIdentifier;
  dynamic details;
  dynamic detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    map['details'] = details;
    map['detail'] = detail;
    map['detail.customerName'] = detail_CustomerName;
    map['transactionIdentifier'] = transactionIdentifier;
    map['details'] = {
      'transactionIdentifier': details_TransactionIdentifier,
    };
    map['detail'] = {
      'validationIdentifier': detail_ValidationIdentifier,
    };
    return map;
  }

}
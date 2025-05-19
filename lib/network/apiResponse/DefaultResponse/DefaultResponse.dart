class DefaultResponse {
  DefaultResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail,
    this.doubleDetails,
    this.transactionIdentifier,
    this.detail_CustomerName,
    this.detail_ValidationIdentifier,
    this.details_TransactionIdentifier,
    this.detail_TransactionIdentifier,
    this.detail_Url
  });

  DefaultResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];

    if (json['details'] is Map) {
      details = json['details'];
      details_TransactionIdentifier = json['details']?['transactionIdentifier'];
    } else if (json['details'] is num) {
      doubleDetails = (json['details'] as num).toDouble();
    }

    detail = json['detail'];
    detail_CustomerName = json['detail']?['customerName'];
    detail_TransactionIdentifier = json['detail']?['transactionIdentifier'];
    transactionIdentifier = json['transactionIdentifier'];
    detail_ValidationIdentifier = json['detail']?['validationIdentifier'];
    detail_Url = json['detail']?['URL'];
  }

  String? status;
  String? code;
  String? message;
  String? detail_CustomerName;
  String? transactionIdentifier;
  String? details_TransactionIdentifier;
  String? detail_TransactionIdentifier;
  String? detail_ValidationIdentifier;
  String? detail_Url;
  double? doubleDetails;
  dynamic details;
  dynamic detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;

    if (details != null && details is Map) {
      map['details'] = details;
    } else {
      map['details'] = doubleDetails; // Only store double if it's not a Map
    }

    map['detail'] = detail;
    map['transactionIdentifier'] = transactionIdentifier;

    if (details is Map) {
      map['details'] = {'transactionIdentifier': details_TransactionIdentifier};
    }

    if (detail is Map) {
      map['detail'] = {'validationIdentifier': detail_ValidationIdentifier};
    }
    map['detail'] = {
      'customerName': detail_CustomerName,
      'transactionIdentifier': detail_TransactionIdentifier,
      'validationIdentifier': detail_ValidationIdentifier,
      'URL': detail_Url,
    };
    return map;
  }


}
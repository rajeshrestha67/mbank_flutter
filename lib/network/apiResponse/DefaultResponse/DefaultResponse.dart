class DefaultResponse {
  DefaultResponse({
    this.status,
    this.code,
    this.message,
    this.details,
    this.detail,
    this.doubleDetails,
    this.stringDetails,
    this.transactionIdentifier,
    this.detail_CustomerName,
    this.detail_ValidationIdentifier,
    this.details_message,
    this.details_TransactionIdentifier,
    this.detail_TransactionIdentifier,
    this.detail_Url,
  });

  String? status;
  String? code;
  String? message;
  String? details_message;
  String? detail_CustomerName;
  String? transactionIdentifier;
  String? details_TransactionIdentifier;
  String? detail_TransactionIdentifier;
  String? detail_ValidationIdentifier;
  String? detail_Url;

  double? doubleDetails;
  String? stringDetails;
  dynamic details;
  dynamic detail;

  DefaultResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];

    final dynamic detailsJson = json['details'];
    if (detailsJson is Map) {
      details = detailsJson;
      details_TransactionIdentifier = detailsJson['transactionIdentifier'];
      details_message = detailsJson['message'];
    } else if (detailsJson is num) {
      doubleDetails = detailsJson.toDouble();
    } else if (detailsJson is String) {
      stringDetails = detailsJson;
    }

    detail = json['detail'];
    if (detail is Map) {
      detail_CustomerName = detail['customerName'];
      detail_TransactionIdentifier = detail['transactionIdentifier'];
      detail_ValidationIdentifier = detail['validationIdentifier'];
      detail_Url = detail['URL'];
    }

    transactionIdentifier = json['transactionIdentifier'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;

    if (details is Map) {
      map['details'] = details;
    } else if (doubleDetails != null) {
      map['details'] = doubleDetails;
    } else if (stringDetails != null) {
      map['details'] = stringDetails;
    }

    if (detail_CustomerName != null ||
        detail_TransactionIdentifier != null ||
        detail_ValidationIdentifier != null ||
        detail_Url != null) {
      map['detail'] = {
        'customerName': detail_CustomerName,
        'transactionIdentifier': detail_TransactionIdentifier,
        'validationIdentifier': detail_ValidationIdentifier,
        'URL': detail_Url,
      };
    } else {
      map['detail'] = detail;
    }

    map['transactionIdentifier'] = transactionIdentifier;

    return map;
  }
}

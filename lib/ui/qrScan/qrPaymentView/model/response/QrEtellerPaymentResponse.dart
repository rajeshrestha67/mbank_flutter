class QrEtellerPaymentResponse {
  QrEtellerPaymentResponse({
      this.code, 
      this.detail, 
      this.details, 
      this.message, 
      this.packages, 
      this.status,});

  QrEtellerPaymentResponse.fromJson(dynamic json) {
    code = json['code'];
    detail = json['detail'];
    details = json['details'] != null ? Details.fromJson(json['details']) : null;
    message = json['message'];
    packages = json['packages'];
    status = json['status'];
  }
  String? code;
  dynamic detail;
  Details? details;
  String? message;
  dynamic packages;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['detail'] = detail;
    if (details != null) {
      map['details'] = details?.toJson();
    }
    map['message'] = message;
    map['packages'] = packages;
    map['status'] = status;
    return map;
  }

}

class Details {
  Details({
      this.localMerchant, 
      this.resultMessage, 
      this.isoCode, 
      this.status, 
      this.transactionIdentifier,});

  Details.fromJson(dynamic json) {
    localMerchant = json['Local Merchant'];
    resultMessage = json['Result Message'];
    isoCode = json['isoCode'];
    status = json['status'];
    transactionIdentifier = json['transactionIdentifier'];
  }
  String? localMerchant;
  String? resultMessage;
  dynamic isoCode;
  String? status;
  int? transactionIdentifier;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Local Merchant'] = localMerchant;
    map['Result Message'] = resultMessage;
    map['isoCode'] = isoCode;
    map['status'] = status;
    map['transactionIdentifier'] = transactionIdentifier;
    return map;
  }

}
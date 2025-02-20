class InterBankTransferResponse {
  InterBankTransferResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  InterBankTransferResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'];
    detail = json['detail'] != null ? Detail.fromJson(json['detail']) : null;
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  String? details;
  Detail? detail;
  dynamic packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    map['details'] = details;
    if (detail != null) {
      map['detail'] = detail?.toJson();
    }
    map['packages'] = packages;
    return map;
  }

}

class Detail {
  Detail({
      this.transactionIdentifier, 
      this.status,});

  Detail.fromJson(dynamic json) {
    transactionIdentifier = json['transactionIdentifier'];
    status = json['status'];
  }
  String? transactionIdentifier;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['transactionIdentifier'] = transactionIdentifier;
    map['status'] = status;
    return map;
  }

}
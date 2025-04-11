class BeneficiaryListResponse {
  BeneficiaryListResponse({
      this.status, 
      this.code, 
      this.message, 
      this.details, 
      this.detail, 
      this.packages,});

  BeneficiaryListResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    if (json['details'] != null) {
      details = [];
      json['details'].forEach((v) {
        details?.add(Details.fromJson(v));
      });
    }
    detail = json['detail'];
    packages = json['packages'];
  }
  String? status;
  String? code;
  String? message;
  List<Details>? details;
  dynamic detail;
  dynamic packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (details != null) {
      map['details'] = details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = detail;
    map['packages'] = packages;
    return map;
  }

}

class Details {
  Details({
      this.id, 
      this.name, 
      this.accountNumber, 
      this.bankName, 
      this.bankBranchName, 
      this.branchCode, 
      this.bankId, 
      this.bankBranchId, 
      this.beneficiaryFlag,});

  Details.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    accountNumber = json['accountNumber'];
    bankName = json['bankName'];
    bankBranchName = json['bankBranchName'];
    branchCode = json['branchCode'];
    bankId = json['bankId'];
    bankBranchId = json['bankBranchId'];
    beneficiaryFlag = json['beneficiaryFlag'];
  }
  int? id;
  String? name;
  String? accountNumber;
  String? bankName;
  String? bankBranchName;
  String? branchCode;
  int? bankId;
  int? bankBranchId;
  bool? beneficiaryFlag;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['accountNumber'] = accountNumber;
    map['bankName'] = bankName;
    map['bankBranchName'] = bankBranchName;
    map['branchCode'] = branchCode;
    map['bankId'] = bankId;
    map['bankBranchId'] = bankBranchId;
    map['beneficiaryFlag'] = beneficiaryFlag;
    return map;
  }

}
class LoadFundBankListDetails {
  LoadFundBankListDetails({
      this.bankName, 
      this.bankShortName, 
      this.bankCode, 
      this.bankLogo,});

  LoadFundBankListDetails.fromJson(dynamic json) {
    bankName = json['bankName'];
    bankShortName = json['bankShortName'];
    bankCode = json['bankCode'];
    bankLogo = json['bankLogo'];
  }
  String? bankName;
  String? bankShortName;
  String? bankCode;
  String? bankLogo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['bankName'] = bankName;
    map['bankShortName'] = bankShortName;
    map['bankCode'] = bankCode;
    map['bankLogo'] = bankLogo;
    return map;
  }

}
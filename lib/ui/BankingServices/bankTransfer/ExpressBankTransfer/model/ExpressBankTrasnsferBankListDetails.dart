class ExpressBankTrasnsferBankListDetails {
  ExpressBankTrasnsferBankListDetails({
      this.institutionName, 
      this.instrumentCode, 
      this.logoUrl, 
      this.isMobileEnabled, 
      this.isLinkAccountEnabled, 
      this.nameMatchPercentage,});

  ExpressBankTrasnsferBankListDetails.fromJson(dynamic json) {
    institutionName = json['InstitutionName'];
    instrumentCode = json['InstrumentCode'];
    logoUrl = json['LogoUrl'];
    isMobileEnabled = json['IsMobileEnabled'];
    isLinkAccountEnabled = json['IsLinkAccountEnabled'];
    nameMatchPercentage = json['NameMatchPercentage'];
  }
  String? institutionName;
  String? instrumentCode;
  String? logoUrl;
  String? isMobileEnabled;
  String? isLinkAccountEnabled;
  double? nameMatchPercentage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['InstitutionName'] = institutionName;
    map['InstrumentCode'] = instrumentCode;
    map['LogoUrl'] = logoUrl;
    map['IsMobileEnabled'] = isMobileEnabled;
    map['IsLinkAccountEnabled'] = isLinkAccountEnabled;
    map['NameMatchPercentage'] = nameMatchPercentage;
    return map;
  }

}
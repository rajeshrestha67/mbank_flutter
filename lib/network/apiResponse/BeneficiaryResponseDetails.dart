class BeneficiaryResponseDetails {
  BeneficiaryResponseDetails({
    int? id,
    String? name,
    String? accountNumber,
    String? bankName,
    String? bankBranchName,
    String? branchCode,
    int? bankId,
    String? bankBranchId,
    bool? beneficiaryFlag,
  }) {
    _id = id;
    _name = name;
    _accountNumber = accountNumber;
    _bankName = bankName;
    _bankBranchName = bankBranchName;
    _branchCode = branchCode;
    _bankId = bankId;
    _bankBranchId = bankBranchId;
    _beneficiaryFlag = beneficiaryFlag;
  }

  BeneficiaryResponseDetails.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _accountNumber = json['accountNumber'];
    _bankName = json['bankName'];
    _bankBranchName = json['bankBranchName'];
    _branchCode = json['branchCode'];
    _bankId = json['bankId'];
    _bankBranchId = json['bankBranchId'];
    _beneficiaryFlag = json['beneficiaryFlag'];
  }

  int? _id;
  String? _name;
  String? _accountNumber;
  String? _bankName;
  String? _bankBranchName;
  String? _branchCode;
  int? _bankId;
  String? _bankBranchId;
  bool? _beneficiaryFlag;

  BeneficiaryResponseDetails copyWith({
    int? id,
    String? name,
    String? accountNumber,
    String? bankName,
    String? bankBranchName,
    String? branchCode,
    int? bankId,
    String? bankBranchId,
    bool? beneficiaryFlag,
  }) =>
      BeneficiaryResponseDetails(
        id: id ?? _id,
        name: name ?? _name,
        accountNumber: accountNumber ?? _accountNumber,
        bankName: bankName ?? _bankName,
        bankBranchName: bankBranchName ?? _bankBranchName,
        branchCode: branchCode ?? _branchCode,
        bankId: bankId ?? _bankId,
        bankBranchId: bankBranchId ?? _bankBranchId,
        beneficiaryFlag: beneficiaryFlag ?? _beneficiaryFlag,
      );

  int? get id => _id;

  String? get name => _name;

  String? get accountNumber => _accountNumber;

  String? get bankName => _bankName;

  String? get bankBranchName => _bankBranchName;

  String? get branchCode => _branchCode;

  int? get bankId => _bankId;

  String? get bankBranchId => _bankBranchId;

  bool? get beneficiaryFlag => _beneficiaryFlag;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['accountNumber'] = _accountNumber;
    map['bankName'] = _bankName;
    map['bankBranchName'] = _bankBranchName;
    map['branchCode'] = _branchCode;
    map['bankId'] = _bankId;
    map['bankBranchId'] = _bankBranchId;
    map['beneficiaryFlag'] = _beneficiaryFlag;
    return map;
  }
}

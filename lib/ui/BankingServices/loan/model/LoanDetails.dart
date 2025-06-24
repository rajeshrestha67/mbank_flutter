class LoanDetails {
  LoanDetails({
      String? accountNumber, 
      String? disbursedAmount, 
      String? balance, 
      String? dueInterest, 
      String? dueInstallment, 
      String? interestRate, 
      String? issuedOn, 
      String? maturesOn, 
      String? product, 
      String? dueFine, 
      String? discount,
      String? branchId,}){
    _accountNumber = accountNumber;
    _disbursedAmount = disbursedAmount;
    _balance = balance;
    _dueInterest = dueInterest;
    _dueInstallment = dueInstallment;
    _interestRate = interestRate;
    _issuedOn = issuedOn;
    _maturesOn = maturesOn;
    _product = product;
    _dueFine = dueFine;
    _discount = discount;
    _branchId = branchId;
}

  LoanDetails.fromJson(dynamic json) {
    _accountNumber = json['accountNumber'];
    _disbursedAmount = json['disbursedAmount'];
    _balance = json['balance'];
    _dueInterest = json['dueInterest'];
    _dueInstallment = json['dueInstallment'];
    _interestRate = json['interestRate'];
    _issuedOn = json['issuedOn'];
    _maturesOn = json['maturesOn'];
    _product = json['product'];
    _dueFine = json['dueFine'];
    _discount = json['discount'];
    _branchId = json['branchId'];
  }
  String? _accountNumber;
  String? _disbursedAmount;
  String? _balance;
  String? _dueInterest;
  String? _dueInstallment;
  String? _interestRate;
  String? _issuedOn;
  String? _maturesOn;
  String? _product;
  String? _dueFine;
  String? _discount;
  String? _branchId;
LoanDetails copyWith({  String? accountNumber,
  String? disbursedAmount,
  String? balance,
  String? dueInterest,
  String? dueInstallment,
  String? interestRate,
  String? issuedOn,
  String? maturesOn,
  String? product,
  String? dueFine,
  String? discount,
  String? branchId,
}) => LoanDetails(  accountNumber: accountNumber ?? _accountNumber,
  disbursedAmount: disbursedAmount ?? _disbursedAmount,
  balance: balance ?? _balance,
  dueInterest: dueInterest ?? _dueInterest,
  dueInstallment: dueInstallment ?? _dueInstallment,
  interestRate: interestRate ?? _interestRate,
  issuedOn: issuedOn ?? _issuedOn,
  maturesOn: maturesOn ?? _maturesOn,
  product: product ?? _product,
  dueFine: dueFine ?? _dueFine,
  discount: discount ?? _discount,
  branchId: branchId ?? _branchId,
);
  String? get accountNumber => _accountNumber;
  String? get disbursedAmount => _disbursedAmount;
  String? get balance => _balance;
  String? get dueInterest => _dueInterest;
  String? get dueInstallment => _dueInstallment;
  String? get interestRate => _interestRate;
  String? get issuedOn => _issuedOn;
  String? get maturesOn => _maturesOn;
  String? get product => _product;
  String? get dueFine => _dueFine;
  String? get discount => _discount;
  String? get branchId => _branchId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['accountNumber'] = _accountNumber;
    map['disbursedAmount'] = _disbursedAmount;
    map['balance'] = _balance;
    map['dueInterest'] = _dueInterest;
    map['dueInstallment'] = _dueInstallment;
    map['interestRate'] = _interestRate;
    map['issuedOn'] = _issuedOn;
    map['maturesOn'] = _maturesOn;
    map['product'] = _product;
    map['dueFine'] = _dueFine;
    map['discount'] = _discount;
    map['branchId'] = _branchId;
    return map;
  }

}
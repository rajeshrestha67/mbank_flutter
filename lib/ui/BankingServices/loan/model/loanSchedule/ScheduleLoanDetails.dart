class ScheduleLoanDetails {
  ScheduleLoanDetails({
      String? product, 
      String? accountNumber, 
      String? interestRate, 
      String? issuedOn, 
      String? maturesOn, 
      int? duration, 
      String? interestType, 
      double? disbursedAmount, 
      double? balance, 
      int? interestInstallments, 
      int? principalInstallments,}){
    _product = product;
    _accountNumber = accountNumber;
    _interestRate = interestRate;
    _issuedOn = issuedOn;
    _maturesOn = maturesOn;
    _duration = duration;
    _interestType = interestType;
    _disbursedAmount = disbursedAmount;
    _balance = balance;
    _interestInstallments = interestInstallments;
    _principalInstallments = principalInstallments;
}

  ScheduleLoanDetails.fromJson(dynamic json) {
    _product = json['product'];
    _accountNumber = json['accountNumber'];
    _interestRate = json['interestRate'];
    _issuedOn = json['issuedOn'];
    _maturesOn = json['maturesOn'];
    _duration = json['duration'];
    _interestType = json['interestType'];
    _disbursedAmount = json['disbursedAmount'];
    _balance = json['balance'];
    _interestInstallments = json['interestInstallments'];
    _principalInstallments = json['principalInstallments'];
  }
  String? _product;
  String? _accountNumber;
  String? _interestRate;
  String? _issuedOn;
  String? _maturesOn;
  int? _duration;
  String? _interestType;
  double? _disbursedAmount;
  double? _balance;
  int? _interestInstallments;
  int? _principalInstallments;
ScheduleLoanDetails copyWith({  String? product,
  String? accountNumber,
  String? interestRate,
  String? issuedOn,
  String? maturesOn,
  int? duration,
  String? interestType,
  double? disbursedAmount,
  double? balance,
  int? interestInstallments,
  int? principalInstallments,
}) => ScheduleLoanDetails(  product: product ?? _product,
  accountNumber: accountNumber ?? _accountNumber,
  interestRate: interestRate ?? _interestRate,
  issuedOn: issuedOn ?? _issuedOn,
  maturesOn: maturesOn ?? _maturesOn,
  duration: duration ?? _duration,
  interestType: interestType ?? _interestType,
  disbursedAmount: disbursedAmount ?? _disbursedAmount,
  balance: balance ?? _balance,
  interestInstallments: interestInstallments ?? _interestInstallments,
  principalInstallments: principalInstallments ?? _principalInstallments,
);
  String? get product => _product;
  String? get accountNumber => _accountNumber;
  String? get interestRate => _interestRate;
  String? get issuedOn => _issuedOn;
  String? get maturesOn => _maturesOn;
  int? get duration => _duration;
  String? get interestType => _interestType;
  double? get disbursedAmount => _disbursedAmount;
  double? get balance => _balance;
  int? get interestInstallments => _interestInstallments;
  int? get principalInstallments => _principalInstallments;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['product'] = _product;
    map['accountNumber'] = _accountNumber;
    map['interestRate'] = _interestRate;
    map['issuedOn'] = _issuedOn;
    map['maturesOn'] = _maturesOn;
    map['duration'] = _duration;
    map['interestType'] = _interestType;
    map['disbursedAmount'] = _disbursedAmount;
    map['balance'] = _balance;
    map['interestInstallments'] = _interestInstallments;
    map['principalInstallments'] = _principalInstallments;
    return map;
  }

}
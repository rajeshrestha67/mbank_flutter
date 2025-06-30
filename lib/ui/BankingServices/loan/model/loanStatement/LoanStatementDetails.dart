class LoanStatementDetails {
  LoanStatementDetails({
    String? tranDate,
    String? interestDate,
    String? statementReference,
    double? issuedAmount,
    double? payment,
    double? principal,
    double? interest,
    double? fine,
    double? discount,
    double? balance,
  }) {
    _tranDate = tranDate;
    _interestDate = interestDate;
    _statementReference = statementReference;
    _issuedAmount = issuedAmount;
    _payment = payment;
    _principal = principal;
    _interest = interest;
    _fine = fine;
    _discount = discount;
    _balance = balance;
  }

  LoanStatementDetails.fromJson(dynamic json) {
    _tranDate = json['tranDate'];
    _interestDate = json['interestDate'];
    _statementReference = json['statementReference'];
    _issuedAmount = json['issuedAmount'];
    _payment = json['payment'];
    _principal = json['principal'];
    _interest = json['interest'];
    _fine = json['fine'];
    _discount = json['discount'];
    _balance = json['balance'];
  }

  String? _tranDate;
  String? _interestDate;
  String? _statementReference;
  double? _issuedAmount;
  double? _payment;
  double? _principal;
  double? _interest;
  double? _fine;
  double? _discount;
  double? _balance;

  LoanStatementDetails copyWith({
    String? tranDate,
    String? interestDate,
    String? statementReference,
    double? issuedAmount,
    double? payment,
    double? principal,
    double? interest,
    double? fine,
    double? discount,
    double? balance,
  }) =>
      LoanStatementDetails(
        tranDate: tranDate ?? _tranDate,
        interestDate: interestDate ?? _interestDate,
        statementReference: statementReference ?? _statementReference,
        issuedAmount: issuedAmount ?? _issuedAmount,
        payment: payment ?? _payment,
        principal: principal ?? _principal,
        interest: interest ?? _interest,
        fine: fine ?? _fine,
        discount: discount ?? _discount,
        balance: balance ?? _balance,
      );

  String? get tranDate => _tranDate;

  String? get interestDate => _interestDate;

  String? get statementReference => _statementReference;

  double? get issuedAmount => _issuedAmount;

  double? get payment => _payment;

  double? get principal => _principal;

  double? get interest => _interest;

  double? get fine => _fine;

  double? get discount => _discount;

  double? get balance => _balance;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tranDate'] = _tranDate;
    map['interestDate'] = _interestDate;
    map['statementReference'] = _statementReference;
    map['issuedAmount'] = _issuedAmount;
    map['payment'] = _payment;
    map['principal'] = _principal;
    map['interest'] = _interest;
    map['fine'] = _fine;
    map['discount'] = _discount;
    map['balance'] = _balance;
    return map;
  }
}

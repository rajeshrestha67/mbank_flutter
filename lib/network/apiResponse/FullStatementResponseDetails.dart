class FullStatementResponseDetails {
  FullStatementResponseDetails({
    num? openingBalance,
    num? closingBalance,
    String? fromDate,
    String? toDate,
    String? accountNumber,
    String? accountType,
    String? address,
    String? pdfUrl,
    List<AccountStatementDtos>? accountStatementDtos,
    String? accountName,}){
    _openingBalance = openingBalance;
    _closingBalance = closingBalance;
    _fromDate = fromDate;
    _toDate = toDate;
    _accountNumber = accountNumber;
    _accountType = accountType;
    _address = address;
    _pdfUrl = pdfUrl;
    _accountStatementDtos = accountStatementDtos;
    _accountName = accountName;
  }

  FullStatementResponseDetails.fromJson(dynamic json) {
    _openingBalance = json['openingBalance'];
    _closingBalance = json['closingBalance'];
    _fromDate = json['fromDate'];
    _toDate = json['toDate'];
    _accountNumber = json['accountNumber'];
    _accountType = json['accountType'];
    _address = json['address'];
    _pdfUrl = json['pdfUrl'];
    if (json['accountStatementDtos'] != null) {
      _accountStatementDtos = [];
      json['accountStatementDtos'].forEach((v) {
        _accountStatementDtos?.add(AccountStatementDtos.fromJson(v));
      });
    }
    _accountName = json['accountName'];
  }
  num? _openingBalance;
  num? _closingBalance;
  String? _fromDate;
  String? _toDate;
  String? _accountNumber;
  String? _accountType;
  String? _address;
  String? _pdfUrl;
  List<AccountStatementDtos>? _accountStatementDtos;
  String? _accountName;
  FullStatementResponseDetails copyWith({  num? openingBalance,
    num? closingBalance,
    String? fromDate,
    String? toDate,
    String? accountNumber,
    String? accountType,
    String? address,
    String? pdfUrl,
    List<AccountStatementDtos>? accountStatementDtos,
    String? accountName,
  }) => FullStatementResponseDetails(  openingBalance: openingBalance ?? _openingBalance,
    closingBalance: closingBalance ?? _closingBalance,
    fromDate: fromDate ?? _fromDate,
    toDate: toDate ?? _toDate,
    accountNumber: accountNumber ?? _accountNumber,
    accountType: accountType ?? _accountType,
    address: address ?? _address,
    pdfUrl: pdfUrl ?? _pdfUrl,
    accountStatementDtos: accountStatementDtos ?? _accountStatementDtos,
    accountName: accountName ?? _accountName,
  );
  num? get openingBalance => _openingBalance;
  num? get closingBalance => _closingBalance;
  String? get fromDate => _fromDate;
  String? get toDate => _toDate;
  String? get accountNumber => _accountNumber;
  String? get accountType => _accountType;
  String? get address => _address;
  String? get pdfUrl => _pdfUrl;
  List<AccountStatementDtos>? get accountStatementDtos => _accountStatementDtos;
  String? get accountName => _accountName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['openingBalance'] = _openingBalance;
    map['closingBalance'] = _closingBalance;
    map['fromDate'] = _fromDate;
    map['toDate'] = _toDate;
    map['accountNumber'] = _accountNumber;
    map['accountType'] = _accountType;
    map['address'] = _address;
    map['pdfUrl'] = _pdfUrl;
    if (_accountStatementDtos != null) {
      map['accountStatementDtos'] = _accountStatementDtos?.map((v) => v.toJson()).toList();
    }
    map['accountName'] = _accountName;
    return map;
  }

}

/// transactionDate : "2020-10-19"
/// remarks : ": 00100100050166000002CASH IN"
/// debit : null
/// credit : 749989.07
/// balance : null

class AccountStatementDtos {
  AccountStatementDtos({
    String? transactionDate,
    String? remarks,
    double? debit,
    double? credit,
    double? balance,}){
    _transactionDate = transactionDate;
    _remarks = remarks;
    _debit = debit;
    _credit = credit;
    _balance = balance;
  }

  AccountStatementDtos.fromJson(dynamic json) {
    _transactionDate = json['transactionDate'];
    _remarks = json['remarks'];
    _debit = json['debit'];
    _credit = json['credit'];
    _balance = json['balance'];
  }
  String? _transactionDate;
  String? _remarks;
  double? _debit;
  double? _credit;
  double? _balance;
  AccountStatementDtos copyWith({  String? transactionDate,
    String? remarks,
    double? debit,
    double? credit,
    double? balance,
  }) => AccountStatementDtos(  transactionDate: transactionDate ?? _transactionDate,
    remarks: remarks ?? _remarks,
    debit: debit ?? _debit,
    credit: credit ?? _credit,
    balance: balance ?? _balance,
  );
  String? get transactionDate => _transactionDate;
  String? get remarks => _remarks;
  double? get debit => _debit;
  double? get credit => _credit;
  dynamic get balance => _balance;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['transactionDate'] = _transactionDate;
    map['remarks'] = _remarks;
    map['debit'] = _debit;
    map['credit'] = _credit;
    map['balance'] = _balance;
    return map;
  }

}
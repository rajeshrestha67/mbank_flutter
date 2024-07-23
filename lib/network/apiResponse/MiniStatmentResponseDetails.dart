class MiniStatementResponseDetails {
  MiniStatementResponseDetails({
    List<MinistatementList>? ministatementList,
    num? availableBalance,
    String? balanceDate,}){
    _ministatementList = ministatementList;
    _availableBalance = availableBalance;
    _balanceDate = balanceDate;
  }

  MiniStatementResponseDetails.fromJson(dynamic json) {
    if (json['ministatementList'] != null) {
      _ministatementList = [];
      json['ministatementList'].forEach((v) {
        _ministatementList?.add(MinistatementList.fromJson(v));
      });
    }
    _availableBalance = json['availableBalance'];
    _balanceDate = json['balanceDate'];
  }
  List<MinistatementList>? _ministatementList;
  num? _availableBalance;
  String? _balanceDate;
  MiniStatementResponseDetails copyWith({  List<MinistatementList>? ministatementList,
    num? availableBalance,
    String? balanceDate,
  }) => MiniStatementResponseDetails(  ministatementList: ministatementList ?? _ministatementList,
    availableBalance: availableBalance ?? _availableBalance,
    balanceDate: balanceDate ?? _balanceDate,
  );
  List<MinistatementList>? get ministatementList => _ministatementList;
  num? get availableBalance => _availableBalance;
  String? get balanceDate => _balanceDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_ministatementList != null) {
      map['ministatementList'] = _ministatementList?.map((v) => v.toJson()).toList();
    }
    map['availableBalance'] = _availableBalance;
    map['balanceDate'] = _balanceDate;
    return map;
  }

}

/// transactionDate : "2024-07-22"
/// remarks : "Ncell Payment"
/// isCredit : false
/// amount : 100.0
/// transactionCode : "N"
/// credit : false

class MinistatementList {
  MinistatementList({
    String? transactionDate,
    String? remarks,
    bool? isCredit,
    num? amount,
    String? transactionCode,
    bool? credit,}){
    _transactionDate = transactionDate;
    _remarks = remarks;
    _isCredit = isCredit;
    _amount = amount;
    _transactionCode = transactionCode;
    _credit = credit;
  }

  MinistatementList.fromJson(dynamic json) {
    _transactionDate = json['transactionDate'];
    _remarks = json['remarks'];
    _isCredit = json['isCredit'];
    _amount = json['amount'];
    _transactionCode = json['transactionCode'];
    _credit = json['credit'];
  }
  String? _transactionDate;
  String? _remarks;
  bool? _isCredit;
  num? _amount;
  String? _transactionCode;
  bool? _credit;
  MinistatementList copyWith({  String? transactionDate,
    String? remarks,
    bool? isCredit,
    num? amount,
    String? transactionCode,
    bool? credit,
  }) => MinistatementList(  transactionDate: transactionDate ?? _transactionDate,
    remarks: remarks ?? _remarks,
    isCredit: isCredit ?? _isCredit,
    amount: amount ?? _amount,
    transactionCode: transactionCode ?? _transactionCode,
    credit: credit ?? _credit,
  );
  String? get transactionDate => _transactionDate;
  String? get remarks => _remarks;
  bool? get isCredit => _isCredit;
  num? get amount => _amount;
  String? get transactionCode => _transactionCode;
  bool? get credit => _credit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['transactionDate'] = _transactionDate;
    map['remarks'] = _remarks;
    map['isCredit'] = _isCredit;
    map['amount'] = _amount;
    map['transactionCode'] = _transactionCode;
    map['credit'] = _credit;
    return map;
  }

}
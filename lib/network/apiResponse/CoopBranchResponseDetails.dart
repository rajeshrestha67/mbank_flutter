class CoopBranchResponseDetails {
  CoopBranchResponseDetails({
    String? date,
    String? baseCurrency,
    String? targetCurrency,
    String? baseValue,
    String? targetBuy,
    String? targetSell,}){
    _date = date;
    _baseCurrency = baseCurrency;
    _targetCurrency = targetCurrency;
    _baseValue = baseValue;
    _targetBuy = targetBuy;
    _targetSell = targetSell;
  }

  CoopBranchResponseDetails.fromJson(dynamic json) {
    _date = json['Date'];
    _baseCurrency = json['BaseCurrency'];
    _targetCurrency = json['TargetCurrency'];
    _baseValue = json['BaseValue'];
    _targetBuy = json['TargetBuy'];
    _targetSell = json['TargetSell'];
  }
  String? _date;
  String? _baseCurrency;
  String? _targetCurrency;
  String? _baseValue;
  String? _targetBuy;
  String? _targetSell;
  CoopBranchResponseDetails copyWith({  String? date,
    String? baseCurrency,
    String? targetCurrency,
    String? baseValue,
    String? targetBuy,
    String? targetSell,
  }) => CoopBranchResponseDetails(  date: date ?? _date,
    baseCurrency: baseCurrency ?? _baseCurrency,
    targetCurrency: targetCurrency ?? _targetCurrency,
    baseValue: baseValue ?? _baseValue,
    targetBuy: targetBuy ?? _targetBuy,
    targetSell: targetSell ?? _targetSell,
  );
  String? get date => _date;
  String? get baseCurrency => _baseCurrency;
  String? get targetCurrency => _targetCurrency;
  String? get baseValue => _baseValue;
  String? get targetBuy => _targetBuy;
  String? get targetSell => _targetSell;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Date'] = _date;
    map['BaseCurrency'] = _baseCurrency;
    map['TargetCurrency'] = _targetCurrency;
    map['BaseValue'] = _baseValue;
    map['TargetBuy'] = _targetBuy;
    map['TargetSell'] = _targetSell;
    return map;
  }

}
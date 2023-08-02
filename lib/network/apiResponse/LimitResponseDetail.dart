
class LimitResponseDetail {
  LimitResponseDetail({
    String? title,
    double? perTransactionLimit,
    int? dailyCountLimit,
    int? remainingDailyCount,
    int? usedDailyCount,
    double? dailyAmountLimit,
    double? remainingDailyAmount,
    double? usedDailyAmount,
    double? monthlyAmountLimit,
    double? remainingMonthlyAmount,
    double? usedMonthlyAmount,}){
    _title = title;
    _perTransactionLimit = perTransactionLimit;
    _dailyCountLimit = dailyCountLimit;
    _remainingDailyCount = remainingDailyCount;
    _usedDailyCount = usedDailyCount;
    _dailyAmountLimit = dailyAmountLimit;
    _remainingDailyAmount = remainingDailyAmount;
    _usedDailyAmount = usedDailyAmount;
    _monthlyAmountLimit = monthlyAmountLimit;
    _remainingMonthlyAmount = remainingMonthlyAmount;
    _usedMonthlyAmount = usedMonthlyAmount;
  }

  LimitResponseDetail.fromJson(dynamic json) {
    _title = json['title'];
    _perTransactionLimit = json['perTransactionLimit'];
    _dailyCountLimit = json['dailyCountLimit'];
    _remainingDailyCount = json['remainingDailyCount'];
    _usedDailyCount = json['usedDailyCount'];
    _dailyAmountLimit = json['dailyAmountLimit'];
    _remainingDailyAmount = json['remainingDailyAmount'];
    _usedDailyAmount = json['usedDailyAmount'];
    _monthlyAmountLimit = json['monthlyAmountLimit'];
    _remainingMonthlyAmount = json['remainingMonthlyAmount'];
    _usedMonthlyAmount = json['usedMonthlyAmount'];
  }
  String? _title;
  double? _perTransactionLimit;
  int? _dailyCountLimit;
  int? _remainingDailyCount;
  int? _usedDailyCount;
  double? _dailyAmountLimit;
  double? _remainingDailyAmount;
  double? _usedDailyAmount;
  double? _monthlyAmountLimit;
  double? _remainingMonthlyAmount;
  double? _usedMonthlyAmount;
  LimitResponseDetail copyWith({  String? title,
    double? perTransactionLimit,
    int? dailyCountLimit,
    int? remainingDailyCount,
    int? usedDailyCount,
    double? dailyAmountLimit,
    double? remainingDailyAmount,
    double? usedDailyAmount,
    double? monthlyAmountLimit,
    double? remainingMonthlyAmount,
    double? usedMonthlyAmount,
  }) => LimitResponseDetail(  title: title ?? _title,
    perTransactionLimit: perTransactionLimit ?? _perTransactionLimit,
    dailyCountLimit: dailyCountLimit ?? _dailyCountLimit,
    remainingDailyCount: remainingDailyCount ?? _remainingDailyCount,
    usedDailyCount: usedDailyCount ?? _usedDailyCount,
    dailyAmountLimit: dailyAmountLimit ?? _dailyAmountLimit,
    remainingDailyAmount: remainingDailyAmount ?? _remainingDailyAmount,
    usedDailyAmount: usedDailyAmount ?? _usedDailyAmount,
    monthlyAmountLimit: monthlyAmountLimit ?? _monthlyAmountLimit,
    remainingMonthlyAmount: remainingMonthlyAmount ?? _remainingMonthlyAmount,
    usedMonthlyAmount: usedMonthlyAmount ?? _usedMonthlyAmount,
  );
  String? get title => _title;
  double? get perTransactionLimit => _perTransactionLimit;
  int? get dailyCountLimit => _dailyCountLimit;
  int? get remainingDailyCount => _remainingDailyCount;
  int? get usedDailyCount => _usedDailyCount;
  double? get dailyAmountLimit => _dailyAmountLimit;
  double? get remainingDailyAmount => _remainingDailyAmount;
  double? get usedDailyAmount => _usedDailyAmount;
  double? get monthlyAmountLimit => _monthlyAmountLimit;
  double? get remainingMonthlyAmount => _remainingMonthlyAmount;
  double? get usedMonthlyAmount => _usedMonthlyAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['perTransactionLimit'] = _perTransactionLimit;
    map['dailyCountLimit'] = _dailyCountLimit;
    map['remainingDailyCount'] = _remainingDailyCount;
    map['usedDailyCount'] = _usedDailyCount;
    map['dailyAmountLimit'] = _dailyAmountLimit;
    map['remainingDailyAmount'] = _remainingDailyAmount;
    map['usedDailyAmount'] = _usedDailyAmount;
    map['monthlyAmountLimit'] = _monthlyAmountLimit;
    map['remainingMonthlyAmount'] = _remainingMonthlyAmount;
    map['usedMonthlyAmount'] = _usedMonthlyAmount;
    return map;
  }

}
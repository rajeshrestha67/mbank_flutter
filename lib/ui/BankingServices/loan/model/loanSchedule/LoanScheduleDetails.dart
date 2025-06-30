class LoanScheduleDetails {
  LoanScheduleDetails({
    int? scheduleNumber,
    String? scheduleDate,
    String? scheduleDateNepali,
    double? scheduleAmount,
    double? principal,
    double? interest,
    double? principalBalance,
  }) {
    _scheduleNumber = scheduleNumber;
    _scheduleDate = scheduleDate;
    _scheduleDateNepali = scheduleDateNepali;
    _scheduleAmount = scheduleAmount;
    _principal = principal;
    _interest = interest;
    _principalBalance = principalBalance;
  }

  LoanScheduleDetails.fromJson(dynamic json) {
    _scheduleNumber = json['scheduleNumber'];
    _scheduleDate = json['scheduleDate'];
    _scheduleDateNepali = json['scheduleDateNepali'];
    _scheduleAmount = json['scheduleAmount'];
    _principal = json['principal'];
    _interest = json['interest'];
    _principalBalance = json['principalBalance'];
  }

  int? _scheduleNumber;
  String? _scheduleDate;
  String? _scheduleDateNepali;
  double? _scheduleAmount;
  double? _principal;
  double? _interest;
  double? _principalBalance;

  LoanScheduleDetails copyWith({
    int? scheduleNumber,
    String? scheduleDate,
    String? scheduleDateNepali,
    double? scheduleAmount,
    double? principal,
    double? interest,
    double? principalBalance,
  }) =>
      LoanScheduleDetails(
        scheduleNumber: scheduleNumber ?? _scheduleNumber,
        scheduleDate: scheduleDate ?? _scheduleDate,
        scheduleDateNepali: scheduleDateNepali ?? _scheduleDateNepali,
        scheduleAmount: scheduleAmount ?? _scheduleAmount,
        principal: principal ?? _principal,
        interest: interest ?? _interest,
        principalBalance: principalBalance ?? _principalBalance,
      );

  int? get scheduleNumber => _scheduleNumber;

  String? get scheduleDate => _scheduleDate;

  String? get scheduleDateNepali => _scheduleDateNepali;

  double? get scheduleAmount => _scheduleAmount;

  double? get principal => _principal;

  double? get interest => _interest;

  double? get principalBalance => _principalBalance;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['scheduleNumber'] = _scheduleNumber;
    map['scheduleDate'] = _scheduleDate;
    map['scheduleDateNepali'] = _scheduleDateNepali;
    map['scheduleAmount'] = _scheduleAmount;
    map['principal'] = _principal;
    map['interest'] = _interest;
    map['principalBalance'] = _principalBalance;
    return map;
  }
}

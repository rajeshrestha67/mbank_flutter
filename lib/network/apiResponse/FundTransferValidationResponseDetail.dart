class FundTransferValidationResponseDetail {
  FundTransferValidationResponseDetail({
    String? status,
    String? message,
    double? matchPercentage,}){
    _status = status;
    _message = message;
    _matchPercentage = matchPercentage;
  }

  FundTransferValidationResponseDetail.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _matchPercentage = json['matchPercentage'];
  }
  String? _status;
  String? _message;
  double? _matchPercentage;
  FundTransferValidationResponseDetail copyWith({  String? status,
    String? message,
    double? matchPercentage,
  }) => FundTransferValidationResponseDetail(  status: status ?? _status,
    message: message ?? _message,
    matchPercentage: matchPercentage ?? _matchPercentage,
  );
  String? get status => _status;
  String? get message => _message;
  double? get matchPercentage => _matchPercentage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    map['matchPercentage'] = _matchPercentage;
    return map;
  }

}
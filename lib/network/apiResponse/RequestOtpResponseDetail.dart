class RequestOtpResponseDetail {
  RequestOtpResponseDetail({
    bool? otpRequired,}){
    _otpRequired = otpRequired;
  }

  RequestOtpResponseDetail.fromJson(dynamic json) {
    _otpRequired = json['otpRequired'];
  }
  bool? _otpRequired;
  RequestOtpResponseDetail copyWith({  bool? otpRequired,
  }) => RequestOtpResponseDetail(  otpRequired: otpRequired ?? _otpRequired,
  );
  bool? get otpRequired => _otpRequired;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['otpRequired'] = _otpRequired;
    return map;
  }

}
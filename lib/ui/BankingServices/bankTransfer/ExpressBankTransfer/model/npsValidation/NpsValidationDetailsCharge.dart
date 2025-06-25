class NpsValidationDetailsCharge {
  NpsValidationDetailsCharge({
      this.message, 
      this.chargeAmount,});

  NpsValidationDetailsCharge.fromJson(dynamic json) {
    message = json['message'];
    chargeAmount = json['chargeAmount'];
  }
  String? message;
  double? chargeAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    map['chargeAmount'] = chargeAmount;
    return map;
  }

}
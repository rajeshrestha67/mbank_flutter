/// status : "M0000"
/// message : "Your NTC PREPAID Top up for 9861446290 of NPR 10.0 was successful as of Mon Jun 19 11:13:13 NPT 2023.TID : 903941143070366 Thank You.-Chandragiri Savings and Credit Cooperative Ltd."
/// transactionIdentifier : "903941143070366"

class TopUpResponse {
  TopUpResponse({
      String? status, 
      String? message, 
      String? transactionIdentifier,}){
    _status = status;
    _message = message;
    _transactionIdentifier = transactionIdentifier;
}

  TopUpResponse.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _transactionIdentifier = json['transactionIdentifier'];
  }
  String? _status;
  String? _message;
  String? _transactionIdentifier;
TopUpResponse copyWith({  String? status,
  String? message,
  String? transactionIdentifier,
}) => TopUpResponse(  status: status ?? _status,
  message: message ?? _message,
  transactionIdentifier: transactionIdentifier ?? _transactionIdentifier,
);
  String? get status => _status;
  String? get message => _message;
  String? get transactionIdentifier => _transactionIdentifier;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['message'] = _message;
    map['transactionIdentifier'] = _transactionIdentifier;
    return map;
  }

}
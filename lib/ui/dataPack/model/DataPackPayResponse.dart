class DataPackPayResponse {
  DataPackPayResponse({
      String? status, 
      String? message, 
      String? transactionIdentifier,}){
    _status = status;
    _message = message;
    _transactionIdentifier = transactionIdentifier;
}

  DataPackPayResponse.fromJson(dynamic json) {
    _status = json['status'];
    _message = json['message'];
    _transactionIdentifier = json['transactionIdentifier'];
  }
  String? _status;
  String? _message;
  String? _transactionIdentifier;
DataPackPayResponse copyWith({  String? status,
  String? message,
  String? transactionIdentifier,
}) => DataPackPayResponse(  status: status ?? _status,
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
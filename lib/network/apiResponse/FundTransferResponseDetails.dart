
class FundTransferResponseDetails {
  FundTransferResponseDetails({
    String? transactionIdentifier,}){
    _transactionIdentifier = transactionIdentifier;
  }

  FundTransferResponseDetails.fromJson(dynamic json) {
    _transactionIdentifier = json['transactionIdentifier'];
  }
  String? _transactionIdentifier;
  FundTransferResponseDetails copyWith({  String? transactionIdentifier,
  }) => FundTransferResponseDetails(  transactionIdentifier: transactionIdentifier ?? _transactionIdentifier,
  );
  String? get transactionIdentifier => _transactionIdentifier;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['transactionIdentifier'] = _transactionIdentifier;
    return map;
  }

}
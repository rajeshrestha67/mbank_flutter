
class FundTransferPayResponseDetail {
  FundTransferPayResponseDetail({
    String? transactionIdentifier,}){
    _transactionIdentifier = transactionIdentifier;
  }

  FundTransferPayResponseDetail.fromJson(dynamic json) {
    _transactionIdentifier = json['transactionIdentifier'];
  }
  String? _transactionIdentifier;
  FundTransferPayResponseDetail copyWith({  String? transactionIdentifier,
  }) => FundTransferPayResponseDetail(  transactionIdentifier: transactionIdentifier ?? _transactionIdentifier,
  );
  String? get transactionIdentifier => _transactionIdentifier;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['transactionIdentifier'] = _transactionIdentifier;
    return map;
  }

}
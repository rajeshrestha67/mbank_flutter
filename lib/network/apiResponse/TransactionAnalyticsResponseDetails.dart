class TransactionAnalyticsResponseDetails {
  TransactionAnalyticsResponseDetails({
    num? incomingTotal,
    num? outgoingTotal,
    List<IncomingDetails>? incomingDetails,
    List<OutgoingDetails>? outgoingDetails,}){
    _incomingTotal = incomingTotal;
    _outgoingTotal = outgoingTotal;
    _incomingDetails = incomingDetails;
    _outgoingDetails = outgoingDetails;
  }

  TransactionAnalyticsResponseDetails.fromJson(dynamic json) {
    _incomingTotal = json['incomingTotal'];
    _outgoingTotal = json['outgoingTotal'];
    if (json['incomingDetails'] != null) {
      _incomingDetails = [];
      json['incomingDetails'].forEach((v) {
        _incomingDetails?.add(IncomingDetails.fromJson(v));
      });
    }
    if (json['outgoingDetails'] != null) {
      _outgoingDetails = [];
      json['outgoingDetails'].forEach((v) {
        _outgoingDetails?.add(OutgoingDetails.fromJson(v));
      });
    }
  }
  num? _incomingTotal;
  num? _outgoingTotal;
  List<IncomingDetails>? _incomingDetails;
  List<OutgoingDetails>? _outgoingDetails;
  TransactionAnalyticsResponseDetails copyWith({  num? incomingTotal,
    num? outgoingTotal,
    List<IncomingDetails>? incomingDetails,
    List<OutgoingDetails>? outgoingDetails,
  }) => TransactionAnalyticsResponseDetails(  incomingTotal: incomingTotal ?? _incomingTotal,
    outgoingTotal: outgoingTotal ?? _outgoingTotal,
    incomingDetails: incomingDetails ?? _incomingDetails,
    outgoingDetails: outgoingDetails ?? _outgoingDetails,
  );
  num? get incomingTotal => _incomingTotal;
  num? get outgoingTotal => _outgoingTotal;
  List<IncomingDetails>? get incomingDetails => _incomingDetails;
  List<OutgoingDetails>? get outgoingDetails => _outgoingDetails;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['incomingTotal'] = _incomingTotal;
    map['outgoingTotal'] = _outgoingTotal;
    if (_incomingDetails != null) {
      map['incomingDetails'] = _incomingDetails?.map((v) => v.toJson()).toList();
    }
    if (_outgoingDetails != null) {
      map['outgoingDetails'] = _outgoingDetails?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// amount : 15864.0
/// title : "Merchant Payment"

class OutgoingDetails {
  OutgoingDetails({
    num? amount,
    String? title,}){
    _amount = amount;
    _title = title;
  }

  OutgoingDetails.fromJson(dynamic json) {
    _amount = json['amount'];
    _title = json['title'];
  }
  num? _amount;
  String? _title;
  OutgoingDetails copyWith({  num? amount,
    String? title,
  }) => OutgoingDetails(  amount: amount ?? _amount,
    title: title ?? _title,
  );
  num? get amount => _amount;
  String? get title => _title;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['amount'] = _amount;
    map['title'] = _title;
    return map;
  }

}

/// amount : 10.0
/// title : "System Settlement"

class IncomingDetails {
  IncomingDetails({
    num? amount,
    String? title,}){
    _amount = amount;
    _title = title;
  }

  IncomingDetails.fromJson(dynamic json) {
    _amount = json['amount'];
    _title = json['title'];
  }
  num? _amount;
  String? _title;
  IncomingDetails copyWith({  num? amount,
    String? title,
  }) => IncomingDetails(  amount: amount ?? _amount,
    title: title ?? _title,
  );
  num? get amount => _amount;
  String? get title => _title;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['amount'] = _amount;
    map['title'] = _title;
    return map;
  }

}
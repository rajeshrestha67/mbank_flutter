class GovernmentRevenueResponseDetails {
  GovernmentRevenueResponseDetails({GovernmentRevenueDetailsHashResponse? hashResponse,}){
    _hashResponse = hashResponse;
  }

  GovernmentRevenueResponseDetails.fromJson(dynamic json) {
    _hashResponse = json['hashResponse'] != null ? GovernmentRevenueDetailsHashResponse.fromJson(json['hashResponse']) : null;
  }
  GovernmentRevenueDetailsHashResponse? _hashResponse;
  GovernmentRevenueResponseDetails copyWith({  GovernmentRevenueDetailsHashResponse? hashResponse,}) => GovernmentRevenueResponseDetails(  hashResponse: hashResponse ?? _hashResponse,);
  GovernmentRevenueDetailsHashResponse? get hashResponse => _hashResponse;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_hashResponse != null) {
      map['hashResponse'] = _hashResponse?.toJson();
    }
    return map;
  }

}

class GovernmentRevenueDetailsHashResponse {
  GovernmentRevenueDetailsHashResponse({
    String? officeName,
    String? totalAmount,
    String? resultMessage,
    String? amount,
    String? serviceCharge,
    String? officeCode,
    String? bankName,
    String? customerName,
    String? remarks,
    String? status,
    String? billerCode,}){
    _officeName = officeName;
    _totalAmount = totalAmount;
    _resultMessage = resultMessage;
    _amount = amount;
    _serviceCharge = serviceCharge;
    _officeCode = officeCode;
    _bankName = bankName;
    _customerName = customerName;
    _remarks = remarks;
    _status = status;
    _billerCode = billerCode;
  }

  GovernmentRevenueDetailsHashResponse.fromJson(dynamic json) {
    _officeName = json['officeName'];
    _totalAmount = json['totalAmount'];
    _resultMessage = json['Result Message'];
    _amount = json['amount'];
    _serviceCharge = json['serviceCharge'];
    _officeCode = json['officeCode'];
    _bankName = json['bankName'];
    _customerName = json['customerName'];
    _remarks = json['remarks'];
    _status = json['status'];
    _billerCode = json['billerCode'];
  }
  String? _officeName;
  String? _totalAmount;
  String? _resultMessage;
  String? _amount;
  String? _serviceCharge;
  String? _officeCode;
  String? _bankName;
  String? _customerName;
  String? _remarks;
  String? _status;
  String? _billerCode;
  GovernmentRevenueDetailsHashResponse copyWith({  String? officeName,
    String? totalAmount,
    String? resultMessage,
    String? amount,
    String? serviceCharge,
    String? officeCode,
    String? bankName,
    String? customerName,
    String? remarks,
    String? status,
    String? billerCode,
  }) => GovernmentRevenueDetailsHashResponse(  officeName: officeName ?? _officeName,
    totalAmount: totalAmount ?? _totalAmount,
    resultMessage: resultMessage ?? _resultMessage,
    amount: amount ?? _amount,
    serviceCharge: serviceCharge ?? _serviceCharge,
    officeCode: officeCode ?? _officeCode,
    bankName: bankName ?? _bankName,
    customerName: customerName ?? _customerName,
    remarks: remarks ?? _remarks,
    status: status ?? _status,
    billerCode: billerCode ?? _billerCode,
  );
  String? get officeName => _officeName;
  String? get totalAmount => _totalAmount;
  String? get resultMessage => _resultMessage;
  String? get amount => _amount;
  String? get serviceCharge => _serviceCharge;
  String? get officeCode => _officeCode;
  String? get bankName => _bankName;
  String? get customerName => _customerName;
  String? get remarks => _remarks;
  String? get status => _status;
  String? get billerCode => _billerCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['officeName'] = _officeName;
    map['totalAmount'] = _totalAmount;
    map['Result Message'] = _resultMessage;
    map['amount'] = _amount;
    map['serviceCharge'] = _serviceCharge;
    map['officeCode'] = _officeCode;
    map['bankName'] = _bankName;
    map['customerName'] = _customerName;
    map['remarks'] = _remarks;
    map['status'] = _status;
    map['billerCode'] = _billerCode;
    return map;
  }

}
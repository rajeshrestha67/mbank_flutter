/// status : "Success"
/// code : "M0000"
/// message : "Current Transactions "
/// details : [{"amount":100.00,"service":"nLoad","serviceTo":"Citizens Bank","accountNumber":"001appdemoaccount","transactionIdentifier":"43461241036461255570","date":"2024-12-18 15:13:05","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":14182003,"createdDate":"2024-12-18 15:13:05","destination":"Citizens Bank","charge":11.3,"totalAmount":100.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":100.00,"service":"nLoad","serviceTo":"Everest","accountNumber":"001appdemoaccount","transactionIdentifier":"01801341817823373383","date":"2024-12-18 15:12:33","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":14181999,"createdDate":"2024-12-18 15:12:33","destination":"Everest","charge":11.3,"totalAmount":100.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":100.00,"service":"nLoad","serviceTo":"Everest","accountNumber":"001appdemoaccount","transactionIdentifier":"20747123508138663421","date":"2024-12-18 15:10:28","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":14181985,"createdDate":"2024-12-18 15:10:28","destination":"Everest","charge":11.3,"totalAmount":100.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":100.00,"service":"nLoad","serviceTo":"Everest","accountNumber":"001appdemoaccount","transactionIdentifier":"84880802702544581054","date":"2024-09-06 12:05:01","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":12738329,"createdDate":"2024-09-06 12:05:01","destination":"Everest","charge":11.3,"totalAmount":100.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":2000.00,"service":"nLoad","serviceTo":"ADBL","accountNumber":"001appdemoaccount","transactionIdentifier":"25076156318307478155","date":"2024-06-26 13:09:51","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":11439634,"createdDate":"2024-06-26 13:09:51","destination":"ADBL","charge":10.0,"totalAmount":2000.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":500.00,"service":"nLoad","serviceTo":"Best  Finance","accountNumber":"001appdemoaccount","transactionIdentifier":"21048172741634545145","date":"2024-06-23 15:33:45","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":11388612,"createdDate":"2024-06-23 15:33:45","destination":"Best  Finance","charge":10.0,"totalAmount":500.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":100.00,"service":"nLoad","serviceTo":"Best  Finance","accountNumber":"001appdemoaccount","transactionIdentifier":"82155300508037854385","date":"2024-06-20 10:58:54","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":11331933,"createdDate":"2024-06-20 10:58:54","destination":"Best  Finance","charge":10.0,"totalAmount":100.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":2000.00,"service":"nLoad","serviceTo":"Citizens Bank","accountNumber":"001appdemoaccount","transactionIdentifier":"61156207200578308233","date":"2024-06-13 13:04:14","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":11214134,"createdDate":"2024-06-13 13:04:14","destination":"Citizens Bank","charge":10.0,"totalAmount":2000.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":100.00,"service":"nLoad","serviceTo":"Citizens Bank","accountNumber":"001appdemoaccount","transactionIdentifier":"66687577425463537602","date":"2024-06-12 16:14:54","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":11199870,"createdDate":"2024-06-12 16:14:54","destination":"Citizens Bank","charge":10.0,"totalAmount":100.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"},{"amount":1000.00,"service":"nLoad","serviceTo":"Best  Finance","accountNumber":"001appdemoaccount","transactionIdentifier":"05438446186558838183","date":"2024-06-12 16:14:32","status":"Initiated","airlinesPdfUrl":null,"sessionId":null,"id":11199867,"createdDate":"2024-06-12 16:14:32","destination":"Best  Finance","charge":10.0,"totalAmount":1000.0,"requestDetail":{},"responseDetail":{},"iconUrl":"/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"}]
/// detail : null

class RecentTransactionApiResponse {
  RecentTransactionApiResponse({
    String? status,
    String? code,
    String? message,
    List<RecentTransactionDetails>? details,
    dynamic detail,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
  }

  RecentTransactionApiResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(RecentTransactionDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }

  String? _status;
  String? _code;
  String? _message;
  List<RecentTransactionDetails>? _details;
  dynamic _detail;

  RecentTransactionApiResponse copyWith({
    String? status,
    String? code,
    String? message,
    List<RecentTransactionDetails>? details,
    dynamic detail,
  }) =>
      RecentTransactionApiResponse(
        status: status ?? _status,
        code: code ?? _code,
        message: message ?? _message,
        details: details ?? _details,
        detail: detail ?? _detail,
      );

  String? get status => _status;

  String? get code => _code;

  String? get message => _message;

  List<RecentTransactionDetails>? get details => _details;

  dynamic get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = _detail;
    return map;
  }
}

/// amount : 100.00
/// service : "nLoad"
/// serviceTo : "Citizens Bank"
/// accountNumber : "001appdemoaccount"
/// transactionIdentifier : "43461241036461255570"
/// date : "2024-12-18 15:13:05"
/// status : "Initiated"
/// airlinesPdfUrl : null
/// sessionId : null
/// id : 14182003
/// createdDate : "2024-12-18 15:13:05"
/// destination : "Citizens Bank"
/// charge : 11.3
/// totalAmount : 100.0
/// requestDetail : {}
/// responseDetail : {}
/// iconUrl : "/mbank/serviceIcon/1616497865749390c3291-bc7b-45f0-8dc3-ea87ffbea740.png"

class RecentTransactionDetails {
  num? _amount;
  String? _service;
  String? _serviceTo;
  String? _accountNumber;
  String? _transactionIdentifier;
  String? _date;
  String? _status;
  dynamic _airlinesPdfUrl;
  dynamic _sessionId;
  num? _id;
  String? _createdDate;
  String? _destination;
  num? _charge;
  num? _totalAmount;
  RequestDetail? _requestDetail;
  dynamic _responseDetail;
  String? _iconUrl;

  RecentTransactionDetails({
    num? amount,
    String? service,
    String? serviceTo,
    String? accountNumber,
    String? transactionIdentifier,
    String? date,
    String? status,
    dynamic airlinesPdfUrl,
    dynamic sessionId,
    num? id,
    String? createdDate,
    String? destination,
    num? charge,
    num? totalAmount,
    RequestDetail? requestDetail,
    dynamic responseDetail,
    String? iconUrl,
  }) {
    _amount = amount;
    _service = service;
    _serviceTo = serviceTo;
    _accountNumber = accountNumber;
    _transactionIdentifier = transactionIdentifier;
    _date = date;
    _status = status;
    _airlinesPdfUrl = airlinesPdfUrl;
    _sessionId = sessionId;
    _id = id;
    _createdDate = createdDate;
    _destination = destination;
    _charge = charge;
    _totalAmount = totalAmount;
    _requestDetail = requestDetail;
    _responseDetail = responseDetail;
    _iconUrl = iconUrl;
  }

  RecentTransactionDetails.fromJson(dynamic json) {
    _amount = json['amount'];
    _service = json['service'];
    _serviceTo = json['serviceTo'];
    _accountNumber = json['accountNumber'];
    _transactionIdentifier = json['transactionIdentifier'];
    _date = json['date'];
    _status = json['status'];
    _airlinesPdfUrl = json['airlinesPdfUrl'];
    _sessionId = json['sessionId'];
    _id = json['id'];
    _createdDate = json['createdDate'];
    _destination = json['destination'];
    _charge = json['charge'];
    _totalAmount = json['totalAmount'];
    _requestDetail = json['requestDetail'] != null ? RequestDetail.fromJson(json['requestDetail']) : null;
    _responseDetail = json['responseDetail'];
    _iconUrl = json['iconUrl'];
  }

  RecentTransactionDetails copyWith({
    num? amount,
    String? service,
    String? serviceTo,
    String? accountNumber,
    String? transactionIdentifier,
    String? date,
    String? status,
    dynamic airlinesPdfUrl,
    dynamic sessionId,
    num? id,
    String? createdDate,
    String? destination,
    num? charge,
    num? totalAmount,
    RequestDetail? requestDetail,
    dynamic responseDetail,
    String? iconUrl,
  }) =>
      RecentTransactionDetails(
        amount: amount ?? _amount,
        service: service ?? _service,
        serviceTo: serviceTo ?? _serviceTo,
        accountNumber: accountNumber ?? _accountNumber,
        transactionIdentifier: transactionIdentifier ?? _transactionIdentifier,
        date: date ?? _date,
        status: status ?? _status,
        airlinesPdfUrl: airlinesPdfUrl ?? _airlinesPdfUrl,
        sessionId: sessionId ?? _sessionId,
        id: id ?? _id,
        createdDate: createdDate ?? _createdDate,
        destination: destination ?? _destination,
        charge: charge ?? _charge,
        totalAmount: totalAmount ?? _totalAmount,
        requestDetail: requestDetail ?? _requestDetail,
        responseDetail: responseDetail ?? _responseDetail,
        iconUrl: iconUrl ?? _iconUrl,
      );

  num? get amount => _amount;

  String? get service => _service;

  String? get serviceTo => _serviceTo;

  String? get accountNumber => _accountNumber;

  String? get transactionIdentifier => _transactionIdentifier;

  String? get date => _date;

  String? get status => _status;

  dynamic get airlinesPdfUrl => _airlinesPdfUrl;

  dynamic get sessionId => _sessionId;

  num? get id => _id;

  String? get createdDate => _createdDate;

  String? get destination => _destination;

  num? get charge => _charge;

  num? get totalAmount => _totalAmount;

  RequestDetail? get requestDetail => _requestDetail;

  dynamic get responseDetail => _responseDetail;

  String? get iconUrl => _iconUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['amount'] = _amount;
    map['service'] = _service;
    map['serviceTo'] = _serviceTo;
    map['accountNumber'] = _accountNumber;
    map['transactionIdentifier'] = _transactionIdentifier;
    map['date'] = _date;
    map['status'] = _status;
    map['airlinesPdfUrl'] = _airlinesPdfUrl;
    map['sessionId'] = _sessionId;
    map['id'] = _id;
    map['createdDate'] = _createdDate;
    map['destination'] = _destination;
    map['charge'] = _charge;
    map['totalAmount'] = _totalAmount;
    if (requestDetail != null) {
      map['requestDetail'] = requestDetail?.toJson();
    }
    map['responseDetail'] = _responseDetail;
    map['iconUrl'] = _iconUrl;
    return map;
  }
}

class RequestDetail {
  RequestDetail({
    this.customerAddress,
    this.amount,
    this.customerId,
    this.officeCode,
    this.mobileNumber,
    this.serviceId,
    this.serviceTo,
    this.customerName,
  });

  RequestDetail.fromJson(dynamic json) {
    customerAddress = json['customer_address'];
    amount = json['amount'];
    customerId = json['customerId'];
    officeCode = json['officeCode'];
    mobileNumber = json['mobile_number'];
    serviceId = json['serviceId'];
    serviceTo = json['serviceTo'];
    customerName = json['customerName'];
  }

  String? customerAddress;
  String? amount;
  String? customerId;
  String? officeCode;
  String? mobileNumber;
  String? serviceId;
  String? serviceTo;
  String? customerName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['customer_address'] = customerAddress;
    map['amount'] = amount;
    map['customerId'] = customerId;
    map['officeCode'] = officeCode;
    map['mobile_number'] = mobileNumber;
    map['serviceId'] = serviceId;
    map['serviceTo'] = serviceTo;
    map['customerName'] = customerName;
    return map;
  }
}

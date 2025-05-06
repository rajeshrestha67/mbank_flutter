class TransactionHistoryResponseTransactionList {
  TransactionHistoryResponseTransactionList({
      this.amount, 
      this.service, 
      this.serviceTo, 
      this.accountNumber, 
      this.transactionIdentifier, 
      this.date, 
      this.status, 
      this.airlinesPdfUrl, 
      this.sessionId, 
      this.id, 
      this.createdDate, 
      this.destination, 
      this.charge, 
      this.totalAmount, 
      this.requestDetail, 
      this.responseDetail, 
      this.iconUrl,
    this.uniqueIdentifier,
    this.ticketStatus
  });

  TransactionHistoryResponseTransactionList.fromJson(dynamic json) {
    amount = json['amount'];
    service = json['service'];
    serviceTo = json['serviceTo'];
    accountNumber = json['accountNumber'];
    transactionIdentifier = json['transactionIdentifier'];
    date = json['date'];
    status = json['status'];
    airlinesPdfUrl = json['airlinesPdfUrl'];
    sessionId = json['sessionId'];
    id = json['id'];
    createdDate = json['createdDate'];
    destination = json['destination'];
    charge = json['charge'];
    totalAmount = json['totalAmount'];
    requestDetail = json['requestDetail'];
    responseDetail = json['responseDetail'];
    iconUrl = json['iconUrl'];
    uniqueIdentifier = json['uniqueIdentifier'];
    ticketStatus = json['ticketStatus'];
  }
  double? amount;
  String? service;
  String? serviceTo;
  String? accountNumber;
  String? transactionIdentifier;
  String? uniqueIdentifier;
  bool? ticketStatus;
  String? date;
  String? status;
  String? airlinesPdfUrl;
  dynamic sessionId;
  int? id;
  String? createdDate;
  String? destination;
  double? charge;
  double? totalAmount;
  dynamic requestDetail;
  dynamic responseDetail;
  String? iconUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['amount'] = amount;
    map['service'] = service;
    map['serviceTo'] = serviceTo;
    map['accountNumber'] = accountNumber;
    map['transactionIdentifier'] = transactionIdentifier;
    map['date'] = date;
    map['status'] = status;
    map['airlinesPdfUrl'] = airlinesPdfUrl;
    map['sessionId'] = sessionId;
    map['id'] = id;
    map['createdDate'] = createdDate;
    map['destination'] = destination;
    map['charge'] = charge;
    map['totalAmount'] = totalAmount;
    map['requestDetail'] = requestDetail;
    map['responseDetail'] = responseDetail;
    map['iconUrl'] = iconUrl;
    map['uniqueIdentifier'] = uniqueIdentifier;
    map['ticketStatus'] = ticketStatus;
    return map;
  }

}
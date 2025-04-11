class FlightBookResponse {
  FlightBookResponse({
      this.status, 
      this.responseStatus, 
      this.message, 
      this.date, 
      this.transactionIdentifier, 
      this.airlinesPdfUrl,});

  FlightBookResponse.fromJson(dynamic json) {
    status = json['status'];
    responseStatus = json['responseStatus'];
    message = json['message'];
    date = json['date'];
    transactionIdentifier = json['transactionIdentifier'];
    airlinesPdfUrl = json['airlinesPdfUrl'];
  }
  String? status;
  String? responseStatus;
  String? message;
  String? date;
  String? transactionIdentifier;
  String? airlinesPdfUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['responseStatus'] = responseStatus;
    map['message'] = message;
    map['date'] = date;
    map['transactionIdentifier'] = transactionIdentifier;
    map['airlinesPdfUrl'] = airlinesPdfUrl;
    return map;
  }

}
class FlightReserveResponse {
  FlightReserveResponse({
      this.responseStatus, 
      this.message, 
      this.refresh, 
      this.detail, 
      this.details, 
      this.status,});

  FlightReserveResponse.fromJson(dynamic json) {
    responseStatus = json['responseStatus'];
    message = json['message'];
    refresh = json['refresh'];
    detail = json['detail'] != null ? Detail.fromJson(json['detail']) : null;
    details = json['details'];
    status = json['status'];
  }
  String? responseStatus;
  String? message;
  dynamic refresh;
  Detail? detail;
  dynamic details;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['responseStatus'] = responseStatus;
    map['message'] = message;
    map['refresh'] = refresh;
    if (detail != null) {
      map['detail'] = detail?.toJson();
    }
    map['details'] = details;
    map['status'] = status;
    return map;
  }

}

class Detail {
  Detail({
      this.ttlTime, 
      this.pnrNo, 
      this.flightId, 
      this.ttlDate, 
      this.reservationStatus, 
      this.status, 
      this.airlineId,});

  Detail.fromJson(dynamic json) {
    ttlTime = json['ttlTime'];
    pnrNo = json['pnrNo'];
    flightId = json['flightId'];
    ttlDate = json['ttlDate'];
    reservationStatus = json['reservationStatus'];
    status = json['status'];
    airlineId = json['airlineId'];
  }
  dynamic ttlTime;
  dynamic pnrNo;
  String? flightId;
  dynamic ttlDate;
  dynamic reservationStatus;
  dynamic status;
  dynamic airlineId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ttlTime'] = ttlTime;
    map['pnrNo'] = pnrNo;
    map['flightId'] = flightId;
    map['ttlDate'] = ttlDate;
    map['reservationStatus'] = reservationStatus;
    map['status'] = status;
    map['airlineId'] = airlineId;
    return map;
  }

}
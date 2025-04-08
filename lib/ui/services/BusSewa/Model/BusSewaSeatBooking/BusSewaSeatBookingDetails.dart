class BusSewaSeatBookingDetails {
  BusSewaSeatBookingDetails({
      this.ticketSrlNo, 
      this.boardingPoints, 
      this.timeout, 
      this.bookingHashValue, 
      this.totalAmount, 
      this.tripType, 
      this.pnrNumber, 
      this.adult, 
      this.uuid, 
      this.child,});

  BusSewaSeatBookingDetails.fromJson(dynamic json) {
    ticketSrlNo = json['ticketSrlNo'];
    boardingPoints = json['boardingPoints'] != null ? json['boardingPoints'].cast<String>() : [];
    timeout = json['timeout'];
    bookingHashValue = json['bookingHashValue'];
    totalAmount = json['totalAmount'];
    tripType = json['tripType'];
    pnrNumber = json['pnrNumber'];
    adult = json['adult'];
    uuid = json['uuid'];
    child = json['child'];
  }
  String? ticketSrlNo;
  List<String>? boardingPoints;
  String? timeout;
  String? bookingHashValue;
  dynamic totalAmount;
  dynamic tripType;
  dynamic pnrNumber;
  dynamic adult;
  dynamic uuid;
  dynamic child;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ticketSrlNo'] = ticketSrlNo;
    map['boardingPoints'] = boardingPoints;
    map['timeout'] = timeout;
    map['bookingHashValue'] = bookingHashValue;
    map['totalAmount'] = totalAmount;
    map['tripType'] = tripType;
    map['pnrNumber'] = pnrNumber;
    map['adult'] = adult;
    map['uuid'] = uuid;
    map['child'] = child;
    return map;
  }

}
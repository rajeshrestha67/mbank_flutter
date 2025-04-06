import 'BusSewaTripSeatLayout.dart';

class BusSewaTripDetails {
  BusSewaTripDetails({
      this.status, 
      this.id, 
      this.date, 
      this.dateEn, 
      this.departureTime, 
      this.lockStatus, 
      this.operator, 
      this.busNo, 
      this.busType, 
      this.multiPrice, 
      this.ticketPrice, 
      this.noOfColumn, 
      this.tripHashcode, 
      this.seatLayout, 
      this.amenities, 
      this.inputTypeCode,});

  BusSewaTripDetails.fromJson(dynamic json) {
    status = json['status'];
    id = json['id'];
    date = json['date'];
    dateEn = json['dateEn'];
    departureTime = json['departureTime'];
    lockStatus = json['lockStatus'];
    operator = json['operator'];
    busNo = json['busNo'];
    busType = json['busType'];
    multiPrice = json['multiPrice'];
    ticketPrice = json['ticketPrice'];
    noOfColumn = json['noOfColumn'];
    tripHashcode = json['tripHashcode'];
    if (json['seatLayout'] != null) {
      seatLayout = [];
      json['seatLayout'].forEach((v) {
        seatLayout?.add(BusSewaTripSeatLayout.fromJson(v));
      });
    }
    amenities = json['amenities'] != null ? json['amenities'].cast<String>() : [];
    inputTypeCode = json['inputTypeCode'];
  }
  int? status;
  String? id;
  String? date;
  String? dateEn;
  String? departureTime;
  bool? lockStatus;
  String? operator;
  String? busNo;
  String? busType;
  bool? multiPrice;
  double? ticketPrice;
  int? noOfColumn;
  String? tripHashcode;
  List<BusSewaTripSeatLayout>? seatLayout;
  List<String>? amenities;
  String? inputTypeCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['id'] = id;
    map['date'] = date;
    map['dateEn'] = dateEn;
    map['departureTime'] = departureTime;
    map['lockStatus'] = lockStatus;
    map['operator'] = operator;
    map['busNo'] = busNo;
    map['busType'] = busType;
    map['multiPrice'] = multiPrice;
    map['ticketPrice'] = ticketPrice;
    map['noOfColumn'] = noOfColumn;
    map['tripHashcode'] = tripHashcode;
    if (seatLayout != null) {
      map['seatLayout'] = seatLayout?.map((v) => v.toJson()).toList();
    }
    map['amenities'] = amenities;
    map['inputTypeCode'] = inputTypeCode;
    return map;
  }

}
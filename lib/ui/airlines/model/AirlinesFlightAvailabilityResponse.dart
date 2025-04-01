class AirlinesFlightAvailabilityResponse {
  AirlinesFlightAvailabilityResponse({
      this.responseStatus, 
      this.message, 
      this.refresh, 
      this.detail, 
      this.details, 
      this.status,});

  AirlinesFlightAvailabilityResponse.fromJson(dynamic json) {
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
      this.flightAvailability,});

  Detail.fromJson(dynamic json) {
    flightAvailability = json['flightAvailability'] != null ? FlightAvailability.fromJson(json['flightAvailability']) : null;
  }
  FlightAvailability? flightAvailability;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (flightAvailability != null) {
      map['flightAvailability'] = flightAvailability?.toJson();
    }
    return map;
  }

}

class FlightAvailability {
  FlightAvailability({
      this.outbound, 
      this.inbound,});

  FlightAvailability.fromJson(dynamic json) {
    outbound = json['outbound'] != null ? Outbound.fromJson(json['outbound']) : null;
    inbound = json['inbound'] != null ? Inbound.fromJson(json['inbound']) : null;
  }
  Outbound? outbound;
  Inbound? inbound;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (outbound != null) {
      map['outbound'] = outbound?.toJson();
    }
    if (inbound != null) {
      map['inbound'] = inbound?.toJson();
    }
    return map;
  }

}

class Inbound {
  Inbound({
      this.availability,});

  Inbound.fromJson(dynamic json) {
    if (json['availability'] != null) {
      availability = [];
      json['availability'].forEach((v) {
        availability?.add(Availability.fromJson(v));
      });
    }
  }
  List<Availability>? availability;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (availability != null) {
      map['availability'] = availability?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Outbound {
  Outbound({
      this.availability,});

  Outbound.fromJson(dynamic json) {
    if (json['availability'] != null) {
      availability = [];
      json['availability'].forEach((v) {
        availability?.add(Availability.fromJson(v));
      });
    }
  }
  List<Availability>? availability;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (availability != null) {
      map['availability'] = availability?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Availability {
  Availability({
      this.airline, 
      this.airlineLogo, 
      this.flightDate, 
      this.flightNo, 
      this.departure, 
      this.departureTime, 
      this.arrival, 
      this.arrivalTime, 
      this.aircraftType, 
      this.adult, 
      this.child, 
      this.infant, 
      this.flightId, 
      this.flightClassCode, 
      this.currency, 
      this.adultFare, 
      this.childFare, 
      this.infantFare, 
      this.resFare, 
      this.fuelSurcharge, 
      this.tax, 
      this.refundable, 
      this.freeBaggage, 
      this.agencyCommission, 
      this.childCommission, 
      this.callingStationId, 
      this.callingStation, 
      this.airlineImage, 
      this.totalFare, 
      this.cashBack,});

  Availability.fromJson(dynamic json) {
    airline = json['airline'];
    airlineLogo = json['airlineLogo'];
    flightDate = json['flightDate'];
    flightNo = json['flightNo'];
    departure = json['departure'];
    departureTime = json['departureTime'];
    arrival = json['arrival'];
    arrivalTime = json['arrivalTime'];
    aircraftType = json['aircraftType'];
    adult = json['adult'];
    child = json['child'];
    infant = json['infant'];
    flightId = json['flightId'];
    flightClassCode = json['flightClassCode'];
    currency = json['currency'];
    adultFare = json['adultFare'];
    childFare = json['childFare'];
    infantFare = json['infantFare'];
    resFare = json['resFare'];
    fuelSurcharge = json['fuelSurcharge'];
    tax = json['tax'];
    refundable = json['refundable'];
    freeBaggage = json['freeBaggage'];
    agencyCommission = json['agencyCommission'];
    childCommission = json['childCommission'];
    callingStationId = json['callingStationId'];
    callingStation = json['callingStation'];
    airlineImage = json['airlineImage'];
    totalFare = json['totalFare'];
    cashBack = json['cashBack'];
  }
  String? airline;
  String? airlineLogo;
  String? flightDate;
  String? flightNo;
  String? departure;
  String? departureTime;
  String? arrival;
  String? arrivalTime;
  String? aircraftType;
  String? adult;
  String? child;
  String? infant;
  String? flightId;
  String? flightClassCode;
  String? currency;
  String? adultFare;
  String? childFare;
  String? infantFare;
  String? resFare;
  String? fuelSurcharge;
  String? tax;
  String? refundable;
  String? freeBaggage;
  String? agencyCommission;
  String? childCommission;
  dynamic callingStationId;
  dynamic callingStation;
  String? airlineImage;
  double? totalFare;
  dynamic cashBack;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['airline'] = airline;
    map['airlineLogo'] = airlineLogo;
    map['flightDate'] = flightDate;
    map['flightNo'] = flightNo;
    map['departure'] = departure;
    map['departureTime'] = departureTime;
    map['arrival'] = arrival;
    map['arrivalTime'] = arrivalTime;
    map['aircraftType'] = aircraftType;
    map['adult'] = adult;
    map['child'] = child;
    map['infant'] = infant;
    map['flightId'] = flightId;
    map['flightClassCode'] = flightClassCode;
    map['currency'] = currency;
    map['adultFare'] = adultFare;
    map['childFare'] = childFare;
    map['infantFare'] = infantFare;
    map['resFare'] = resFare;
    map['fuelSurcharge'] = fuelSurcharge;
    map['tax'] = tax;
    map['refundable'] = refundable;
    map['freeBaggage'] = freeBaggage;
    map['agencyCommission'] = agencyCommission;
    map['childCommission'] = childCommission;
    map['callingStationId'] = callingStationId;
    map['callingStation'] = callingStation;
    map['airlineImage'] = airlineImage;
    map['totalFare'] = totalFare;
    map['cashBack'] = cashBack;
    return map;
  }

}
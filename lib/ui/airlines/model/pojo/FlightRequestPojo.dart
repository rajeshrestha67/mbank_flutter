import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesNationalityResponse.dart';

class FlightRequestPojo {
  Services services;
  bool isRoundTrip;
  String? departureDate;
  String? arrivalDate;
  int? adultCount;
  int? childCount;
  AirlinesNationalityDetails? nationalityDetails;

  Availability? departureFlight;
  Availability? arrivalFlight;
  List<AirlinesNationalityDetails>? nationalityList=[];


  FlightRequestPojo({
    required this.services,
    required this.isRoundTrip,
    this.departureDate,
    this.arrivalDate,
    this.adultCount,
    this.childCount,
    this.nationalityDetails,
    this.departureFlight,
    this.arrivalFlight,
    this.nationalityList,
  });
}

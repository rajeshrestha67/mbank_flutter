import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesNationalityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/FlightReserveResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/ContactPersonPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/PassengerDetailPojo.dart';


class FlightRequestPojo {
  Services services;
  bool isRoundTrip;
  String? departureDate;
  String? arrivalDate;
  int? adultCount;
  int? childCount;
  AirlinesNationalityDetails? nationalityDetails;

  double? totalAmount;
  double? cashback;

  Availability? departureFlight;
  Availability? arrivalFlight;
  List<AirlinesNationalityDetails>? nationalityList = [];
  List<PassengerDetailPojo>? passengersList = [];
  ContactPersonPojo? contactPersonPojo;
  FlightReserveResponse? flightReserveResponse;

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
    this.passengersList,
    this.contactPersonPojo,
    this.totalAmount,
    this.cashback,
    this.flightReserveResponse,
  });

  String getTotalAmount() {
    double totalFare = 0;
    if (departureFlight == null && arrivalFlight == null) {
      return "0.0";
    } else {
      if (departureFlight != null) {
        double departure = departureFlight?.totalFare ?? 0.0;
        totalFare = totalFare + departure;
      }

      if (arrivalFlight != null) {
        double arrivalFare = arrivalFlight?.totalFare ?? 0.0;
        totalFare = totalFare + arrivalFare;
      }
    }
    //totalAmount = totalFare;
    return totalFare.toString();
  }

  String getTotalAgencyCommission() {
    double totalCommission = 0;
    int passengers = passengersList?.length ?? 0;
    if (departureFlight == null && arrivalFlight == null) {
      return "0.0";
    } else {
      if (departureFlight != null) {
        double departureCommission = parseDouble(departureFlight?.agencyCommission ?? "0.0") * passengers;
        totalCommission = totalCommission + departureCommission;
      }

      if (arrivalFlight != null) {
        double arrivalCommission = parseDouble(arrivalFlight?.agencyCommission ?? "0.0") * passengers;
        totalCommission = totalCommission + arrivalCommission;
      }
    }
    return totalCommission.toString();
  }

  double parseDouble(String? value) {
    try {
      return double.parse("$value");
    } on Exception catch (e) {
      return 0.0;
    }
  }
}

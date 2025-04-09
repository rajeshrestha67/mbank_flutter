import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripDetails.dart';

class BusSewaRequestPojo {
  Services services;
  String? fromLocation;
  String? toLocation;
  String? date;
  BusSewaTripDetails? busSewaTripDetails;
  List<String>? selectedSeatsList = [];
  String? ticketId;
  String? remarks;
  String? bookingHashValue;
  String? boardingPoint;
  String? contactName;
  String? contactNumber;
  String? contactEmail;
  String? totalPrice;

  BusSewaRequestPojo({
    required this.services,
    this.fromLocation,
    this.toLocation,
    this.date,
    this.busSewaTripDetails,
    this.selectedSeatsList,
    this.ticketId,
    this.remarks,
    this.bookingHashValue,
    this.boardingPoint,
    this.contactName,
    this.contactNumber,
    this.contactEmail,
    this.totalPrice
  });

  String totalTicketPrice() {
    final seatCount = selectedSeatsList?.length ?? 0;
    final pricePerTicket = busSewaTripDetails?.ticketPrice ?? 0;
    return (seatCount * pricePerTicket).toString();
  }

}
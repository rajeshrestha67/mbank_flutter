class FlightAvailabilityRequestPojo {
  String serviceIdentifier;
  String flightDate;
  String? returnDate;
  String sectorFrom;
  String sectorTo;
  String tripType;
  String adultNumber;
  String childNumber;
  String nationality;

  FlightAvailabilityRequestPojo(
    this.serviceIdentifier,
    this.flightDate,
    this.returnDate,
    this.sectorFrom,
    this.sectorTo,
    this.tripType,
    this.adultNumber,
    this.childNumber,
    this.nationality,
  );
}

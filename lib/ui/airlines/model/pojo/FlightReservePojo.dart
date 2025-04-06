class FlightReservePojo {
  String serviceIdentifier;
  String flightId;
  String returnFlightId;
  String amount;
  String cashBack;

  FlightReservePojo(
    this.serviceIdentifier,
    this.flightId,
    this.returnFlightId,
    this.amount,
    this.cashBack,
  );
}

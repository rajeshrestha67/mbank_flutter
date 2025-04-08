abstract class BusSewaEvent {
  const BusSewaEvent();
}

class BusSewaLocationRequest extends BusSewaEvent {}

class BusSewaLocationListSearch extends BusSewaEvent {
  final String searchText;
  BusSewaLocationListSearch({required this.searchText});
}

class BusSewaTripsRequest extends BusSewaEvent {
  final String fromSector;
  final String toSector;
  final String departureDate;
  final String shift;
  BusSewaTripsRequest({required this.fromSector,required this.toSector, required this.departureDate, required this.shift});
}
class BusSewaSeatBookingRequest extends BusSewaEvent {
  final String amount;
  final List<String> seats;
  final String busId;
  BusSewaSeatBookingRequest({required this.amount,required this.seats, required this.busId, });
}
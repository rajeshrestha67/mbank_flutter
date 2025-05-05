class CableCarRequestPojo {
  String? customerContact;
  String? customerEmail;
  String? customerName;
  String? searchId;
  String? totalAmount;
  List<CableCarDetailTicket> tickets;

  CableCarRequestPojo({
    this.customerContact,
    this.customerEmail,
    this.customerName,
    this.searchId,
    this.totalAmount,
    required this.tickets,
  });

  Map<String, dynamic> toJson() => {
    'customerContact': customerContact,
    'customerEmail': customerEmail,
    'customerName': customerName,
    'searchId': searchId,
    'totalAmount': totalAmount,
    'tickets': tickets.map((e) => e.toJson()).toList(),
  };
}

class CableCarDetailTicket {
  String? passengerCount;
  String? passengerType;
  double? tripPrice;
  String? tripType;

  CableCarDetailTicket({
    this.passengerCount,
    this.passengerType,
    this.tripPrice,
    this.tripType,
  });

  Map<String, dynamic> toJson() => {
    'passengerCount': passengerCount,
    'passengerType': passengerType,
    'tripPrice': tripPrice,
    'tripType': tripType,
  };
}

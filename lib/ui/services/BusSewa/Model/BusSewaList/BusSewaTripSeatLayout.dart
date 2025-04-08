import 'dart:ffi';

class BusSewaTripSeatLayout {
  BusSewaTripSeatLayout({
      this.displayName, 
      this.bookingStatus,
    this.isBusSeatSelected
  });

  BusSewaTripSeatLayout.fromJson(dynamic json) {
    displayName = json['displayName'];
    bookingStatus = json['bookingStatus'];
  }
  String? displayName;
  String? bookingStatus;
  bool? isBusSeatSelected = false;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['displayName'] = displayName;
    map['bookingStatus'] = bookingStatus;
    return map;
  }

}
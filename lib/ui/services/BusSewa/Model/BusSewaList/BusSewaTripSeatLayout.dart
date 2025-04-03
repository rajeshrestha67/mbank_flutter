class BusSewaTripSeatLayout {
  BusSewaTripSeatLayout({
      this.displayName, 
      this.bookingStatus,});

  BusSewaTripSeatLayout.fromJson(dynamic json) {
    displayName = json['displayName'];
    bookingStatus = json['bookingStatus'];
  }
  String? displayName;
  String? bookingStatus;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['displayName'] = displayName;
    map['bookingStatus'] = bookingStatus;
    return map;
  }

}
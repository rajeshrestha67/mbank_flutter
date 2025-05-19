class CableCarResponseDataValues {
  CableCarResponseDataValues({
      this.tripType, 
      this.passengerType, 
      this.passengerTypeDesc, 
      this.price,
      this.count});

  CableCarResponseDataValues.fromJson(dynamic json) {
    tripType = json['tripType'];
    passengerType = json['passengerType'];
    passengerTypeDesc = json['passengerTypeDesc'];
    price = json['price'];
  }
  String? tripType;
  String? passengerType;
  String? passengerTypeDesc;
  double? price;
  int? count = 0;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tripType'] = tripType;
    map['passengerType'] = passengerType;
    map['passengerTypeDesc'] = passengerTypeDesc;
    map['price'] = price;
    return map;
  }

}
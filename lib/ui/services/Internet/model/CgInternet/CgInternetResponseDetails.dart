class CgInternetResponseDetails {
  CgInternetResponseDetails({
      this.type, 
      this.status, 
      this.expiryDate, 
      this.returnCode, 
      this.returnMessage, 
      this.name, 
      this.userId, 
      this.address, 
      this.area, 
      this.city, 
      this.state, 
      this.nation, 
      this.mobileNo, 
      this.telephone, 
      this.email, 
      this.currentPlanName, 
      this.dueAmount,});

  CgInternetResponseDetails.fromJson(dynamic json) {
    type = json['type'];
    status = json['status'];
    expiryDate = json['expiryDate'];
    returnCode = json['returnCode'];
    returnMessage = json['returnMessage'];
    name = json['name'];
    userId = json['userId'];
    address = json['address'];
    area = json['area'];
    city = json['city'];
    state = json['state'];
    nation = json['nation'];
    mobileNo = json['mobileNo'];
    telephone = json['telephone'];
    email = json['email'];
    currentPlanName = json['currentPlanName'];
    dueAmount = json['dueAmount'];
  }
  String? type;
  String? status;
  String? expiryDate;
  String? returnCode;
  String? returnMessage;
  String? name;
  String? userId;
  String? address;
  dynamic area;
  String? city;
  String? state;
  String? nation;
  dynamic mobileNo;
  String? telephone;
  String? email;
  String? currentPlanName;
  String? dueAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = type;
    map['status'] = status;
    map['expiryDate'] = expiryDate;
    map['returnCode'] = returnCode;
    map['returnMessage'] = returnMessage;
    map['name'] = name;
    map['userId'] = userId;
    map['address'] = address;
    map['area'] = area;
    map['city'] = city;
    map['state'] = state;
    map['nation'] = nation;
    map['mobileNo'] = mobileNo;
    map['telephone'] = telephone;
    map['email'] = email;
    map['currentPlanName'] = currentPlanName;
    map['dueAmount'] = dueAmount;
    return map;
  }

}
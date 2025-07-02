class InternetGeneralHashResponse {
  InternetGeneralHashResponse({
      this.reserveInfo, 
      this.wlinkUserName, 
      this.resultMessage, 
      this.subscribedPackageName, 
      this.paymentMessage, 
      this.dueAmount, 
      this.amount, 
      this.isNew, 
      this.sessionId, 
      this.customerName, 
      this.subscribedPackageType, 
      this.status,});

  InternetGeneralHashResponse.fromJson(dynamic json) {
    reserveInfo = json['Reserve Info'];
    wlinkUserName = json['wlinkUserName'];
    resultMessage = json['Result Message'];
    subscribedPackageName = json['subscribedPackageName'];
    paymentMessage = json['paymentMessage'];
    dueAmount = json['dueAmount'];
    amount = json['Amount'];
    isNew = json['isNew'];
    sessionId = json['sessionId'];
    customerName = json['customerName'];
    subscribedPackageType = json['subscribedPackageType'];
    status = json['status'];
  }
  String? reserveInfo;
  String? wlinkUserName;
  String? resultMessage;
  String? subscribedPackageName;
  String? paymentMessage;
  String? dueAmount;
  String? amount;
  String? isNew;
  String? sessionId;
  String? customerName;
  String? subscribedPackageType;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Reserve Info'] = reserveInfo;
    map['wlinkUserName'] = wlinkUserName;
    map['Result Message'] = resultMessage;
    map['subscribedPackageName'] = subscribedPackageName;
    map['paymentMessage'] = paymentMessage;
    map['dueAmount'] = dueAmount;
    map['Amount'] = amount;
    map['isNew'] = isNew;
    map['sessionId'] = sessionId;
    map['customerName'] = customerName;
    map['subscribedPackageType'] = subscribedPackageType;
    map['status'] = status;
    return map;
  }

}
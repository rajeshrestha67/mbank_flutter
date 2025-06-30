class TrafficBillHashResponse {
  TrafficBillHashResponse({
      this.resultMessage, 
      this.amount, 
      this.charge, 
      this.formattedFinalAmount, 
      this.hashCharge, 
      this.customerName, 
      this.remarks, 
      this.status, 
      this.billerCode,});

  TrafficBillHashResponse.fromJson(dynamic json) {
    resultMessage = json['Result Message'];
    amount = json['amount'];
    charge = json['charge'];
    formattedFinalAmount = json['formattedFinalAmount'];
    hashCharge = json['hashCharge'];
    customerName = json['customerName'];
    remarks = json['remarks'];
    status = json['status'];
    billerCode = json['billerCode'];
  }
  String? resultMessage;
  String? amount;
  String? charge;
  String? formattedFinalAmount;
  String? hashCharge;
  String? customerName;
  String? remarks;
  String? status;
  String? billerCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Result Message'] = resultMessage;
    map['amount'] = amount;
    map['charge'] = charge;
    map['formattedFinalAmount'] = formattedFinalAmount;
    map['hashCharge'] = hashCharge;
    map['customerName'] = customerName;
    map['remarks'] = remarks;
    map['status'] = status;
    map['billerCode'] = billerCode;
    return map;
  }

}
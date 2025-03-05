class KhanepaniBillResponseDetails {
  KhanepaniBillResponseDetails({
      this.status, 
      this.customerCode, 
      this.customerName, 
      this.address, 
      this.mobileNumber, 
      this.currentMonthDues, 
      this.currentMonthDiscount, 
      this.currentMonthFine, 
      this.totalCreditSalesAmount, 
      this.totalAdvanceAmount, 
      this.previousDues, 
      this.totalDues, 
      this.serviceCharge, 
      this.meaterNo, 
      this.statements,});

  KhanepaniBillResponseDetails.fromJson(dynamic json) {
    status = json['status'];
    customerCode = json['customer_code'];
    customerName = json['customer_name'];
    address = json['address'];
    mobileNumber = json['mobile_number'];
    currentMonthDues = json['current_month_dues'];
    currentMonthDiscount = json['current_month_discount'];
    currentMonthFine = json['current_month_fine'];
    totalCreditSalesAmount = json['total_credit_sales_amount'];
    totalAdvanceAmount = json['total_advance_amount'];
    previousDues = json['previous_dues'];
    totalDues = json['total_dues'];
    serviceCharge = json['service_charge'];
    meaterNo = json['meaterNo'];
    statements = json['statements'];
  }
  String? status;
  String? customerCode;
  String? customerName;
  String? address;
  String? mobileNumber;
  String? currentMonthDues;
  String? currentMonthDiscount;
  String? currentMonthFine;
  String? totalCreditSalesAmount;
  String? totalAdvanceAmount;
  String? previousDues;
  String? totalDues;
  String? serviceCharge;
  dynamic meaterNo;
  dynamic statements;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['customer_code'] = customerCode;
    map['customer_name'] = customerName;
    map['address'] = address;
    map['mobile_number'] = mobileNumber;
    map['current_month_dues'] = currentMonthDues;
    map['current_month_discount'] = currentMonthDiscount;
    map['current_month_fine'] = currentMonthFine;
    map['total_credit_sales_amount'] = totalCreditSalesAmount;
    map['total_advance_amount'] = totalAdvanceAmount;
    map['previous_dues'] = previousDues;
    map['total_dues'] = totalDues;
    map['service_charge'] = serviceCharge;
    map['meaterNo'] = meaterNo;
    map['statements'] = statements;
    return map;
  }

}
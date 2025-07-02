import 'DishHomeInternetHasMapResponsePackages.dart';

class DishHomeInternetDetailsHashMapResponse {
  DishHomeInternetDetailsHashMapResponse({
      this.customerType, 
      this.responseCode, 
      this.package, 
      this.quantity, 
      this.expiryDate, 
      this.sessionId, 
      this.packages, 
      this.resultMessage, 
      this.zone, 
      this.district, 
      this.customerStatus, 
      this.customerClass, 
      this.customerId, 
      this.ispCustomerId, 
      this.yearlyPrice, 
      this.status,});

  DishHomeInternetDetailsHashMapResponse.fromJson(dynamic json) {
    customerType = json['customer_type'];
    responseCode = json['response_code'];
    package = json['package'];
    quantity = json['quantity'];
    expiryDate = json['expiry_date'];
    sessionId = json['session_id'];
    if (json['packages'] != null) {
      packages = [];
      json['packages'].forEach((v) {
        packages?.add(DishHomeInternetHasMapResponsePackages.fromJson(v));
      });
    }
    resultMessage = json['Result Message'];
    zone = json['zone'];
    district = json['district'];
    customerStatus = json['customer_status'];
    customerClass = json['customer_class'];
    customerId = json['customer_id'];
    ispCustomerId = json['isp_customer_id'];
    yearlyPrice = json['yearly_price'];
    status = json['status'];
  }
  String? customerType;
  String? responseCode;
  String? package;
  String? quantity;
  String? expiryDate;
  int? sessionId;
  List<DishHomeInternetHasMapResponsePackages>? packages;
  String? resultMessage;
  String? zone;
  String? district;
  String? customerStatus;
  String? customerClass;
  String? customerId;
  String? ispCustomerId;
  String? yearlyPrice;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['customer_type'] = customerType;
    map['response_code'] = responseCode;
    map['package'] = package;
    map['quantity'] = quantity;
    map['expiry_date'] = expiryDate;
    map['session_id'] = sessionId;
    if (packages != null) {
      map['packages'] = packages?.map((v) => v.toJson()).toList();
    }
    map['Result Message'] = resultMessage;
    map['zone'] = zone;
    map['district'] = district;
    map['customer_status'] = customerStatus;
    map['customer_class'] = customerClass;
    map['customer_id'] = customerId;
    map['isp_customer_id'] = ispCustomerId;
    map['yearly_price'] = yearlyPrice;
    map['status'] = status;
    return map;
  }

}
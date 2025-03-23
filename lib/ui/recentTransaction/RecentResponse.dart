// class RecentResponse {
//   RecentResponse({
//       this.status,
//       this.code,
//       this.message,
//       this.details,
//       this.detail,
//       this.packages,});
//
//   RecentResponse.fromJson(dynamic json) {
//     status = json['status'];
//     code = json['code'];
//     message = json['message'];
//     if (json['details'] != null) {
//       details = [];
//       json['details'].forEach((v) {
//         details?.add(Details.fromJson(v));
//       });
//     }
//     detail = json['detail'];
//     packages = json['packages'];
//   }
//   String? status;
//   String? code;
//   String? message;
//   List<Details>? details;
//   dynamic detail;
//   dynamic packages;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['status'] = status;
//     map['code'] = code;
//     map['message'] = message;
//     if (details != null) {
//       map['details'] = details?.map((v) => v.toJson()).toList();
//     }
//     map['detail'] = detail;
//     map['packages'] = packages;
//     return map;
//   }
//
// }
//
// class Details {
//   Details({
//       this.amount,
//       this.service,
//       this.serviceTo,
//       this.accountNumber,
//       this.transactionIdentifier,
//       this.date,
//       this.status,
//       this.airlinesPdfUrl,
//       this.sessionId,
//       this.id,
//       this.createdDate,
//       this.destination,
//       this.charge,
//       this.totalAmount,
//       this.requestDetail,
//       this.responseDetail,
//       this.iconUrl,});
//
//   Details.fromJson(dynamic json) {
//     amount = json['amount'];
//     service = json['service'];
//     serviceTo = json['serviceTo'];
//     accountNumber = json['accountNumber'];
//     transactionIdentifier = json['transactionIdentifier'];
//     date = json['date'];
//     status = json['status'];
//     airlinesPdfUrl = json['airlinesPdfUrl'];
//     sessionId = json['sessionId'];
//     id = json['id'];
//     createdDate = json['createdDate'];
//     destination = json['destination'];
//     charge = json['charge'];
//     totalAmount = json['totalAmount'];
//     requestDetail = json['requestDetail'] != null ? RequestDetail.fromJson(json['requestDetail']) : null;
//     responseDetail = json['responseDetail'] != null ? ResponseDetail.fromJson(json['responseDetail']) : null;
//     iconUrl = json['iconUrl'];
//   }
//   double? amount;
//   String? service;
//   String? serviceTo;
//   String? accountNumber;
//   String? transactionIdentifier;
//   String? date;
//   String? status;
//   dynamic airlinesPdfUrl;
//   dynamic sessionId;
//   int? id;
//   String? createdDate;
//   String? destination;
//   double? charge;
//   double? totalAmount;
//   RequestDetail? requestDetail;
//   ResponseDetail? responseDetail;
//   String? iconUrl;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['amount'] = amount;
//     map['service'] = service;
//     map['serviceTo'] = serviceTo;
//     map['accountNumber'] = accountNumber;
//     map['transactionIdentifier'] = transactionIdentifier;
//     map['date'] = date;
//     map['status'] = status;
//     map['airlinesPdfUrl'] = airlinesPdfUrl;
//     map['sessionId'] = sessionId;
//     map['id'] = id;
//     map['createdDate'] = createdDate;
//     map['destination'] = destination;
//     map['charge'] = charge;
//     map['totalAmount'] = totalAmount;
//     if (requestDetail != null) {
//       map['requestDetail'] = requestDetail?.toJson();
//     }
//     if (responseDetail != null) {
//       map['responseDetail'] = responseDetail?.toJson();
//     }
//     map['iconUrl'] = iconUrl;
//     return map;
//   }
//
// }
//
// class ResponseDetail {
//   ResponseDetail({
//       this.resultMessage,
//       this.isoCode,
//       this.transactionIdentifier,
//       this.serviceTo,
//       this.status,});
//
//   ResponseDetail.fromJson(dynamic json) {
//     resultMessage = json['Result Message'];
//     isoCode = json['isoCode'];
//     transactionIdentifier = json['transactionIdentifier'];
//     serviceTo = json['serviceTo'];
//     status = json['status'];
//   }
//   String? resultMessage;
//   String? isoCode;
//   String? transactionIdentifier;
//   String? serviceTo;
//   String? status;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['Result Message'] = resultMessage;
//     map['isoCode'] = isoCode;
//     map['transactionIdentifier'] = transactionIdentifier;
//     map['serviceTo'] = serviceTo;
//     map['status'] = status;
//     return map;
//   }
//
// }
//
// class RequestDetail {
//   RequestDetail({
//       this.customerAddress,
//       this.amount,
//       this.customerId,
//       this.officeCode,
//       this.mobileNumber,
//       this.serviceId,
//       this.serviceTo,
//       this.customerName,});
//
//   RequestDetail.fromJson(dynamic json) {
//     customerAddress = json['customer_address'];
//     amount = json['amount'];
//     customerId = json['customerId'];
//     officeCode = json['officeCode'];
//     mobileNumber = json['mobile_number'];
//     serviceId = json['serviceId'];
//     serviceTo = json['serviceTo'];
//     customerName = json['customerName'];
//   }
//   String? customerAddress;
//   String? amount;
//   String? customerId;
//   String? officeCode;
//   String? mobileNumber;
//   String? serviceId;
//   String? serviceTo;
//   String? customerName;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['customer_address'] = customerAddress;
//     map['amount'] = amount;
//     map['customerId'] = customerId;
//     map['officeCode'] = officeCode;
//     map['mobile_number'] = mobileNumber;
//     map['serviceId'] = serviceId;
//     map['serviceTo'] = serviceTo;
//     map['customerName'] = customerName;
//     return map;
//   }
//
// }
import 'KuklInquiryDetail.dart';
import 'KuklInquiryDetailSessionInfo.dart';

class KuklInquiryDetail {
  KuklInquiryDetail({
      this.address, 
      this.amount, 
      this.areaNumber, 
      this.billMonth, 
      this.boardAmount, 
      this.customerCode, 
      this.customerName, 
      this.customerNo, 
      this.penalty, 
      this.sessionInfo,
    this.hashMappedResponse,
  });

  KuklInquiryDetail.fromJson(dynamic json) {
    address = json['address'];
    amount = json['amount'];
    areaNumber = json['areaNumber'];
    billMonth = json['billMonth'];
    boardAmount = json['boardAmount'];
    customerCode = json['customerCode'];
    customerName = json['customerName'];
    customerNo = json['customerNo'];
    penalty = json['penalty'];
    // sessionInfo = json['sessionInfo'] != null ? KuklInquiryDetailSessionInfo.fromJson(json['sessionInfo']) : null;
    final rawHash = json['sessionInfo'];
    if (rawHash is Map<String, dynamic>) {
      sessionInfo = KuklInquiryDetailSessionInfo.fromJson(rawHash);
      hashMappedResponse = rawHash.map((key, value) =>
          MapEntry(key.toString(), value.toString()));
    }
  }
  String? address;
  double? amount;
  String? areaNumber;
  String? billMonth;
  double? boardAmount;
  String? customerCode;
  String? customerName;
  String? customerNo;
  double? penalty;
  KuklInquiryDetailSessionInfo? sessionInfo;
  Map<String, String>? hashMappedResponse;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['address'] = address;
    map['amount'] = amount;
    map['areaNumber'] = areaNumber;
    map['billMonth'] = billMonth;
    map['boardAmount'] = boardAmount;
    map['customerCode'] = customerCode;
    map['customerName'] = customerName;
    map['customerNo'] = customerNo;
    map['penalty'] = penalty;
    if (sessionInfo != null) {
      map['sessionInfo'] = sessionInfo?.toJson();
    }
    return map;
  }

}
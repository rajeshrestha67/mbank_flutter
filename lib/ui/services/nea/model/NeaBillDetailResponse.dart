class NeaBillDetailResponse {
  String? status;
  dynamic code;
  String? message;
  Details? details;
  dynamic detail;
  dynamic packages;

  NeaBillDetailResponse({
    this.status,
    this.code,
    this.message,
    this.details,
    this.detail,
    this.packages,
  });

  NeaBillDetailResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    details = json['details'] != null ? Details.fromJson(json['details']) : null;
    detail = json['detail'];
    packages = json['packages'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (details != null) {
      map['details'] = details?.toJson();
    }
    map['detail'] = detail;
    map['packages'] = packages;
    return map;
  }
}

class Details {
  Map<String, String>? hashResponse;
  List<NeaPaymentDetails>? payment;

  Details({this.hashResponse, this.payment});

  Details.fromJson(dynamic json) {
    hashResponse = Map<String, String>.from(json['hashResponse'].map((key, value) => MapEntry(key.toString(), value.toString())));
    if (json['payment'] != null) {
      payment = [];
      json['payment'].forEach((v) {
        payment?.add(NeaPaymentDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (hashResponse != null) {
      map['hashResponse'] = hashResponse;
    }
    if (payment != null) {
      map['payment'] = payment?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class NeaPaymentDetails {
  NeaPaymentDetails({
    this.j,
    this.billDate,
    this.amountfact,
    this.i,
    this.commisvalue,
    this.amount,
    this.amountstep,
    this.requestId,
    this.commission,
    this.fio,
    this.destination,
    this.amountmin,
    this.id,
    this.billAmount,
    this.showCounter,
    this.description,
    this.codserv,
    this.amountmask,
    this.amountmax,
    this.status,
  });

  NeaPaymentDetails.fromJson(dynamic json) {
    j = json['_j'];
    billDate = json['_billDate'];
    amountfact = json['_amountfact'];
    i = json['_i'];
    commisvalue = json['_commisvalue'];
    amount = json['_amount'];
    amountstep = json['_amountstep'];
    requestId = json['_requestId'];
    commission = json['_commission'];
    fio = json['_fio'];
    destination = json['_destination'];
    amountmin = json['_amountmin'];
    id = json['_id'];
    billAmount = json['_billAmount'];
    showCounter = json['_show_counter'];
    description = json['_description'];
    codserv = json['_codserv'];
    amountmask = json['_amountmask'];
    amountmax = json['_amountmax'];
    status = json['_status'];
  }

  dynamic j;
  String? billDate;
  dynamic amountfact;
  dynamic i;
  dynamic commisvalue;
  String? amount;
  dynamic amountstep;
  dynamic requestId;
  dynamic commission;
  dynamic fio;
  dynamic destination;
  dynamic amountmin;
  dynamic id;
  String? billAmount;
  dynamic showCounter;
  String? description;
  dynamic codserv;
  dynamic amountmask;
  dynamic amountmax;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_j'] = j;
    map['_billDate'] = billDate;
    map['_amountfact'] = amountfact;
    map['_i'] = i;
    map['_commisvalue'] = commisvalue;
    map['_amount'] = amount;
    map['_amountstep'] = amountstep;
    map['_requestId'] = requestId;
    map['_commission'] = commission;
    map['_fio'] = fio;
    map['_destination'] = destination;
    map['_amountmin'] = amountmin;
    map['_id'] = id;
    map['_billAmount'] = billAmount;
    map['_show_counter'] = showCounter;
    map['_description'] = description;
    map['_codserv'] = codserv;
    map['_amountmask'] = amountmask;
    map['_amountmax'] = amountmax;
    map['_status'] = status;
    return map;
  }
}

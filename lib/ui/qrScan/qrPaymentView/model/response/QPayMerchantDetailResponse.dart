class QPayMerchantDetailResponse {
  QPayMerchantDetailResponse({
    this.status,
    this.code,
    this.message,
    this.qPayMerchantDetails,
    this.detail,
    this.packages,
  });

  QPayMerchantDetailResponse.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    message = json['message'];
    qPayMerchantDetails = json['details'] != null ? QPayMerchantDetails.fromJson(json['details']) : null;
    detail = json['detail'];
    packages = json['packages'];
  }

  String? status;
  String? code;
  dynamic message;
  QPayMerchantDetails? qPayMerchantDetails;
  dynamic detail;
  dynamic packages;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    map['message'] = message;
    if (qPayMerchantDetails != null) {
      map['details'] = qPayMerchantDetails?.toJson();
    }
    map['detail'] = detail;
    map['packages'] = packages;
    return map;
  }
}

class QPayMerchantDetails {
  //bank transfer attributes
  bool? bankTransfer;
  bool? internalFundTransfer;
  AccountDetails? accountDetails;
  String? status;

  //load wallet attributes
  String? walletId;
  String? walletType;
  bool? loadWallet = false;
  String? name;

  //fone pay qr attributes
  String? amount;
  String? extraAmount;
  String? merchantCity;
  bool? webRequest = false;
  String? merchantName;
  bool? fonepay = false;
  String? merchantId;
  bool? nqr = false;
  String? currencyCode;
  String? imageUrl;
  List<String>? imageUrls;

  //dynamic extraAmountType;
  //dynamic generatedTxnId;
  // String? countryCode;
  // dynamic serviceInfoId;
  // dynamic destinationCustomerId;

  QPayMerchantDetails({
    this.bankTransfer = false,
    this.internalFundTransfer = false,
    this.accountDetails,
    this.status,
    this.walletId,
    this.walletType,
    this.loadWallet = false,
    this.name,
    this.amount,
    this.extraAmount,
    this.merchantCity,
    this.webRequest = false,
    this.merchantName,
    this.fonepay = false,
    this.merchantId,
    this.nqr = false,
    this.currencyCode,
    this.imageUrl,
    this.imageUrls,
    /*this.extraAmountType,
    this.generatedTxnId,
    this.countryCode,
    this.serviceInfoId,
    this.destinationCustomerId,*/
  });

  QPayMerchantDetails.fromJson(dynamic json) {
    bankTransfer = json['bankTransfer'] ?? false;
    internalFundTransfer = json['internalFundTransfer'] ?? false;
    accountDetails = json['accountDetails'] != null ? AccountDetails.fromJson(json['accountDetails']) : null;
    status = json['status'];

    walletId = json['walletId'];
    walletType = json['walletType'];
    loadWallet = json['loadWallet'] ?? false;
    name = json['name'];

    amount = json['amount'];
    extraAmount = json['extraAmount'];
    merchantCity = json['merchant_city'];
    webRequest = json['webRequest'] ?? false;
    merchantName = json['merchant_name'];
    fonepay = json['fonepay'] ?? false;
    merchantId = json['merchant_id'];
    nqr = json['nqr'] = false;
    currencyCode = json['currency_code'];
    imageUrl = json['imageUrl'];
    imageUrls = json['imageUrls'] != null ? List<String>.from(json['imageUrls']) : null;
    // extraAmountType = json['extraAmountType'];
    // generatedTxnId = json['generatedTxnId'];
    // countryCode = json['country_code'];
    // serviceInfoId = json['serviceInfoId'];
    // destinationCustomerId = json['destinationCustomerId'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['bankTransfer'] = bankTransfer;
    map['internalFundTransfer'] = internalFundTransfer;
    if (accountDetails != null) {
      map['accountDetails'] = accountDetails?.toJson();
    }
    map['status'] = status;

    map['walletId'] = walletId;
    map['walletType'] = walletType;
    map['loadWallet'] = loadWallet;
    map['name'] = name;

    map['amount'] = amount;
    map['extraAmount'] = extraAmount;
    map['merchant_city'] = merchantCity;
    map['webRequest'] = webRequest;
    map['merchant_name'] = merchantName;
    map['fonepay'] = fonepay;
    map['merchant_id'] = merchantId;
    map['nqr'] = nqr;
    map['imageUrl'] = imageUrl;
    if (imageUrls != null) {
      map['imageUrls'] = imageUrls;
    }
    // map['extraAmountType'] = extraAmountType;
    // map['currency_code'] = currencyCode;
    // map['generatedTxnId'] = generatedTxnId;
    // map['country_code'] = countryCode;
    // map['serviceInfoId'] = serviceInfoId;
    // map['destinationCustomerId'] = destinationCustomerId;
    return map;
  }
}

class AccountDetails {
  AccountDetails({
    this.accountNumber,
    this.accountName,
    this.bankCode,
    this.branchCode,
    this.bankName,
  });

  AccountDetails.fromJson(dynamic json) {
    accountNumber = json['accountNumber'];
    accountName = json['accountName'];
    bankCode = json['bankCode'];
    branchCode = json['branchCode'];
    bankName = json['bankName'];
  }

  String? accountNumber;
  String? accountName;
  String? bankCode;
  dynamic branchCode;
  String? bankName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['accountNumber'] = accountNumber;
    map['accountName'] = accountName;
    map['bankCode'] = bankCode;
    map['branchCode'] = branchCode;
    map['bankName'] = bankName;
    return map;
  }
}

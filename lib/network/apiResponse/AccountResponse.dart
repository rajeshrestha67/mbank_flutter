import 'package:floor/floor.dart';

class AccountResponse {
  AccountResponse({
    String? status,
    String? code,
    String? message,
    List<AccountDetails>? details,
    dynamic detail,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
  }

  AccountResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(AccountDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }

  String? _status;
  String? _code;
  String? _message;
  List<AccountDetails>? _details;
  dynamic _detail;

  String? get status => _status;

  String? get code => _code;

  String? get message => _message;

  List<AccountDetails>? get details => _details;

  dynamic get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = _detail;
    return map;
  }
}

// @entity
class AccountDetails {
  AccountDetails({
    num? id,
    String? branch,
    String? accountNumber,
    String? mainCode,
    String? customer,
    String? bank,
    String? accountMode,
    String? status,
    num? branchId,
    String? branchCode,
    String? cbsBaranchCode,
    num? bankId,
    dynamic uniqueId,
    num? customerId,
    bool? smsSubscribed,
    bool? internetBanking,
    bool? mobileBanking,
    dynamic availableBalance,
    dynamic accruedInterest,
    bool? primary,
  }) {
    _id = id;
    _branch = branch;
    _accountNumber = accountNumber;
    _mainCode = mainCode;
    _customer = customer;
    _bank = bank;
    _accountMode = accountMode;
    _status = status;
    _branchId = branchId;
    _branchCode = branchCode;
    _cbsBaranchCode = cbsBaranchCode;
    _bankId = bankId;
    _uniqueId = uniqueId;
    _customerId = customerId;
    _smsSubscribed = smsSubscribed;
    _internetBanking = internetBanking;
    _mobileBanking = mobileBanking;
    _availableBalance = availableBalance;
    _accruedInterest = accruedInterest;
    _primary = primary;
  }

  AccountDetails.fromJson(dynamic json) {
    _id = json['id'];
    _branch = json['branch'];
    _accountNumber = json['accountNumber'];
    _mainCode = json['mainCode'];
    _customer = json['customer'];
    _bank = json['bank'];
    _accountMode = json['accountMode'];
    _status = json['status'];
    _branchId = json['branchId'];
    _branchCode = json['branchCode'];
    _cbsBaranchCode = json['cbsBaranchCode'];
    _bankId = json['bankId'];
    _uniqueId = json['uniqueId'];
    _customerId = json['customerId'];
    _smsSubscribed = json['smsSubscribed'];
    _internetBanking = json['internetBanking'];
    _mobileBanking = json['mobileBanking'];
    _availableBalance = json['availableBalance'];
    _accruedInterest = json['accruedInterest'];
    _primary = json['primary'];
  }

  //@primaryKey
  num? _id;
  String? _branch;
  String? _accountNumber;
  String? _mainCode;
  String? _customer;
  String? _bank;
  String? _accountMode;
  String? _status;
  num? _branchId;
  String? _branchCode;
  String? _cbsBaranchCode;
  num? _bankId;
  dynamic _uniqueId;
  num? _customerId;
  bool? _smsSubscribed;
  bool? _internetBanking;
  bool? _mobileBanking;
  dynamic _availableBalance;
  dynamic _accruedInterest;
  bool? _primary;

  num? get id => _id;

  String? get branch => _branch;

  String? get accountNumber => _accountNumber;

  String? get mainCode => _mainCode;

  String? get customer => _customer;

  String? get bank => _bank;

  String? get accountMode => _accountMode;

  String? get status => _status;

  num? get branchId => _branchId;

  String? get branchCode => _branchCode;

  String? get cbsBaranchCode => _cbsBaranchCode;

  num? get bankId => _bankId;

  dynamic get uniqueId => _uniqueId;

  num? get customerId => _customerId;

  bool? get smsSubscribed => _smsSubscribed;

  bool? get internetBanking => _internetBanking;

  bool? get mobileBanking => _mobileBanking;

  dynamic get availableBalance => _availableBalance;

  dynamic get accruedInterest => _accruedInterest;

  bool? get primary => _primary;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['branch'] = _branch;
    map['accountNumber'] = _accountNumber;
    map['mainCode'] = _mainCode;
    map['customer'] = _customer;
    map['bank'] = _bank;
    map['accountMode'] = _accountMode;
    map['status'] = _status;
    map['branchId'] = _branchId;
    map['branchCode'] = _branchCode;
    map['cbsBaranchCode'] = _cbsBaranchCode;
    map['bankId'] = _bankId;
    map['uniqueId'] = _uniqueId;
    map['customerId'] = _customerId;
    map['smsSubscribed'] = _smsSubscribed;
    map['internetBanking'] = _internetBanking;
    map['mobileBanking'] = _mobileBanking;
    map['availableBalance'] = _availableBalance;
    map['accruedInterest'] = _accruedInterest;
    map['primary'] = _primary;
    return map;
  }
}

class CustomerDetailResponse {
  CustomerDetailResponse({
    String? status,
    String? code,
    String? message,
    Details? details,
    dynamic detail,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
  }

  CustomerDetailResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details =
        json['details'] != null ? Details.fromJson(json['details']) : null;
    _detail = json['detail'];
  }

  String? _status;
  String? _code;
  String? _message;
  Details? _details;
  dynamic _detail;

  String? get status => _status;

  String? get code => _code;

  String? get message => _message;

  Details? get details => _details;

  dynamic get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.toJson();
    }
    map['detail'] = _detail;
    return map;
  }
}

class Details {
  Details({
    String? fullName,
    String? addressOne,
    String? mobileNumber,
    String? firstName,
    String? addressTwo,
    String? middleName,
    String? lastName,
    String? city,
    String? state,
    String? email,
    String? bank,
    String? bankBranch,
    bool? alertType,
    bool? mobileBanking,
    bool? smsService,
    String? bankBranchCode,
    bool? appVerification,
    bool? beneficiaryFlag,
    String? deviceToken,
    String? bankCode,
    List<AccountDetail>? accountDetail,
    num? oauthTokenCount,
    bool? firebaseToken,
    String? gender,
    String? dateOfBirth,
    String? otpString,
    bool? bankTransferOtp,
    num? unseenNotificationCount,
    bool? registered,
  }) {
    _fullName = fullName;
    _addressOne = addressOne;
    _mobileNumber = mobileNumber;
    _firstName = firstName;
    _addressTwo = addressTwo;
    _middleName = middleName;
    _lastName = lastName;
    _city = city;
    _state = state;
    _email = email;
    _bank = bank;
    _bankBranch = bankBranch;
    _alertType = alertType;
    _mobileBanking = mobileBanking;
    _smsService = smsService;
    _bankBranchCode = bankBranchCode;
    _appVerification = appVerification;
    _beneficiaryFlag = beneficiaryFlag;
    _deviceToken = deviceToken;
    _bankCode = bankCode;
    _accountDetail = accountDetail;
    _oauthTokenCount = oauthTokenCount;
    _firebaseToken = firebaseToken;
    _gender = gender;
    _dateOfBirth = dateOfBirth;
    _otpString = otpString;
    _bankTransferOtp = bankTransferOtp;
    _unseenNotificationCount = unseenNotificationCount;
    _registered = registered;
  }

  Details.fromJson(dynamic json) {
    _fullName = json['fullName'];
    _addressOne = json['addressOne'];
    _mobileNumber = json['mobileNumber'];
    _firstName = json['firstName'];
    _addressTwo = json['addressTwo'];
    _middleName = json['middleName'];
    _lastName = json['lastName'];
    _city = json['city'];
    _state = json['state'];
    _email = json['email'];
    _bank = json['bank'];
    _bankBranch = json['bankBranch'];
    _alertType = json['alertType'];
    _mobileBanking = json['mobileBanking'];
    _smsService = json['smsService'];
    _bankBranchCode = json['bankBranchCode'];
    _appVerification = json['appVerification'];
    _beneficiaryFlag = json['beneficiaryFlag'];
    _deviceToken = json['deviceToken'];
    _bankCode = json['bankCode'];
    if (json['accountDetail'] != null) {
      _accountDetail = [];
      json['accountDetail'].forEach((v) {
        _accountDetail?.add(AccountDetail.fromJson(v));
      });
    }
    _oauthTokenCount = json['oauthTokenCount'];
    _firebaseToken = json['firebaseToken'];
    _gender = json['gender'];
    _dateOfBirth = json['dateOfBirth'];
    _otpString = json['otpString'];
    _bankTransferOtp = json['bankTransferOtp'];
    _unseenNotificationCount = json['unseenNotificationCount'];
    _registered = json['registered'];
  }

  String? _fullName;
  String? _addressOne;
  String? _mobileNumber;
  String? _firstName;
  String? _addressTwo;
  String? _middleName;
  String? _lastName;
  String? _city;
  String? _state;
  String? _email;
  String? _bank;
  String? _bankBranch;
  bool? _alertType;
  bool? _mobileBanking;
  bool? _smsService;
  String? _bankBranchCode;
  bool? _appVerification;
  bool? _beneficiaryFlag;
  String? _deviceToken;
  String? _bankCode;
  List<AccountDetail>? _accountDetail;
  num? _oauthTokenCount;
  bool? _firebaseToken;
  String? _gender;
  String? _dateOfBirth;
  String? _otpString;
  bool? _bankTransferOtp;
  num? _unseenNotificationCount;
  bool? _registered;

  String? get fullName => _fullName;

  String? get addressOne => _addressOne;

  String? get mobileNumber => _mobileNumber;

  String? get firstName => _firstName;

  String? get addressTwo => _addressTwo;

  String? get middleName => _middleName;

  String? get lastName => _lastName;

  String? get city => _city;

  String? get state => _state;

  String? get email => _email;

  String? get bank => _bank;

  String? get bankBranch => _bankBranch;

  bool? get alertType => _alertType;

  bool? get mobileBanking => _mobileBanking;

  bool? get smsService => _smsService;

  String? get bankBranchCode => _bankBranchCode;

  bool? get appVerification => _appVerification;

  bool? get beneficiaryFlag => _beneficiaryFlag;

  String? get deviceToken => _deviceToken;

  String? get bankCode => _bankCode;

  List<AccountDetail>? get accountDetail => _accountDetail;

  num? get oauthTokenCount => _oauthTokenCount;

  bool? get firebaseToken => _firebaseToken;

  String? get gender => _gender;

  String? get dateOfBirth => _dateOfBirth;

  String? get otpString => _otpString;

  bool? get bankTransferOtp => _bankTransferOtp;

  num? get unseenNotificationCount => _unseenNotificationCount;

  bool? get registered => _registered;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['fullName'] = _fullName;
    map['addressOne'] = _addressOne;
    map['mobileNumber'] = _mobileNumber;
    map['firstName'] = _firstName;
    map['addressTwo'] = _addressTwo;
    map['middleName'] = _middleName;
    map['lastName'] = _lastName;
    map['city'] = _city;
    map['state'] = _state;
    map['email'] = _email;
    map['bank'] = _bank;
    map['bankBranch'] = _bankBranch;
    map['alertType'] = _alertType;
    map['mobileBanking'] = _mobileBanking;
    map['smsService'] = _smsService;
    map['bankBranchCode'] = _bankBranchCode;
    map['appVerification'] = _appVerification;
    map['beneficiaryFlag'] = _beneficiaryFlag;
    map['deviceToken'] = _deviceToken;
    map['bankCode'] = _bankCode;
    if (_accountDetail != null) {
      map['accountDetail'] = _accountDetail?.map((v) => v.toJson()).toList();
    }
    map['oauthTokenCount'] = _oauthTokenCount;
    map['firebaseToken'] = _firebaseToken;
    map['gender'] = _gender;
    map['dateOfBirth'] = _dateOfBirth;
    map['otpString'] = _otpString;
    map['bankTransferOtp'] = _bankTransferOtp;
    map['unseenNotificationCount'] = _unseenNotificationCount;
    map['registered'] = _registered;
    return map;
  }
}

class AccountDetail {
  AccountDetail({
    String? interestRate,
    String? accountType,
    String? branchName,
    String? accruedInterest,
    String? accountNumber,
    String? accountHolderName,
    String? availableBalance,
    String? branchCode,
    String? mainCode,
    String? minimumBalance,
    String? clientCode,
    String? actualBalance,
    String? mobileBanking,
    String? sms,
    String? id,
    String? primary,
  }) {
    _branchCode = branchCode;
    _mainCode = mainCode;
    _accountType = accountType;
    _mobileBanking = mobileBanking;
    _sms = sms;
    _branchName = branchName;
    _id = id;
    _accountNumber = accountNumber;
    _primary = primary;
    _interestRete = interestRete;
    _accruedInterest = accruedInterest;
    _accountHolderName = accountHolderName;
    _availableBalance = availableBalance;
    _minimumBalance = minimumBalance;
    _clientCode = clientCode;
    _actualBalance = actualBalance;
  }

  AccountDetail.fromJson(dynamic json) {
    _branchCode = json['branchCode'];
    _mainCode = json['mainCode'];
    _accountType = json['accountType'];
    _mobileBanking = json['mobileBanking'];
    _sms = json['sms'];
    _branchName = json['branchName'];
    _id = json['id'];
    _accountNumber = json['accountNumber'];
    _primary = json['primary'];
    _interestRete = json['interestRete'];
    _accruedInterest = json['accruedInterest'];
    _accountHolderName = json['accountHolderName'];
    _availableBalance = json['availableBalance'];
    _minimumBalance = json['minimumBalance'];
    _clientCode = json['clientCode'];
    _actualBalance = json['actualBalance'];
  }

  String? _branchCode;
  String? _mainCode;
  String? _accountType;
  String? _mobileBanking;
  String? _sms;
  String? _branchName;
  String? _id;
  String? _accountNumber;
  String? _primary;
  String? _interestRete;
  String? _accruedInterest;
  String? _accountHolderName;
  String? _availableBalance;
  String? _minimumBalance;
  String? _clientCode;
  String? _actualBalance;

  String? get branchCode => _branchCode;

  String? get mainCode => _mainCode;

  String? get accountType => _accountType;

  String? get mobileBanking => _mobileBanking;

  String? get sms => _sms;

  String? get branchName => _branchName;

  String? get id => _id;

  String? get accountNumber => _accountNumber;

  String? get primary => _primary;

  String? get interestRete => _interestRete;

  String? get accruedInterest => _accruedInterest;

  String? get accountHolderName => _accountHolderName;

  String? get availableBalance => _availableBalance;

  String? get minimumBalance => _minimumBalance;

  String? get clientCode => _clientCode;

  String? get actualBalance => _actualBalance;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['branchCode'] = _branchCode;
    map['mainCode'] = _mainCode;
    map['accountType'] = _accountType;
    map['mobileBanking'] = _mobileBanking;
    map['sms'] = _sms;
    map['branchName'] = _branchName;
    map['id'] = _id;
    map['accountNumber'] = _accountNumber;
    map['primary'] = _primary;
    map['interestRete'] = _interestRete;
    map['accruedInterest'] = _accruedInterest;
    map['accountHolderName'] = _accountHolderName;
    map['availableBalance'] = _availableBalance;
    map['minimumBalance'] = _minimumBalance;
    map['clientCode'] = _clientCode;
    map['actualBalance'] = _actualBalance;
    return map;
  }
}

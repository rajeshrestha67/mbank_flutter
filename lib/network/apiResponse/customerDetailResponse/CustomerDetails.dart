import 'package:floor/floor.dart';

import 'AccountDetail.dart';

@entity
class CustomerDetails {
  CustomerDetails({
    this.fullName,
    this.addressOne,
    required this.mobileNumber,
    this.firstName,
    this.addressTwo,
    this.middleName,
    this.lastName,
    this.city,
    this.state,
    this.email,
    this.bank,
    this.bankBranch,
    this.alertType,
    this.mobileBanking,
    this.smsService,
    this.bankBranchCode,
    this.appVerification,
    this.beneficiaryFlag,
    this.deviceToken,
    this.bankCode,
    this.accountDetail,
    this.oauthTokenCount,
    this.firebaseToken,
    this.gender,
    this.dateOfBirth,
    this.imageUrl,
    this.otpString,
    this.bankTransferOtp,
    this.unseenNotificationCount,
    this.idtype,
    this.idnumber,
    this.isEtellerEnabled,
    this.registered,
  });

  CustomerDetails.fromJson(dynamic json) {
    fullName = json['fullName'];
    addressOne = json['addressOne'];
    mobileNumber = json['mobileNumber'];
    firstName = json['firstName'];
    addressTwo = json['addressTwo'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    city = json['city'];
    state = json['state'];
    email = json['email'];
    bank = json['bank'];
    bankBranch = json['bankBranch'];
    alertType = json['alertType'];
    mobileBanking = json['mobileBanking'];
    smsService = json['smsService'];
    bankBranchCode = json['bankBranchCode'];
    appVerification = json['appVerification'];
    beneficiaryFlag = json['beneficiaryFlag'];
    deviceToken = json['deviceToken'];
    bankCode = json['bankCode'];
    if (json['accountDetail'] != null) {
      accountDetail = [];
      json['accountDetail'].forEach((v) {
        accountDetail?.add(AccountDetail.fromJson(v));
      });
    }
    oauthTokenCount = json['oauthTokenCount'];
    firebaseToken = json['firebaseToken'];
    gender = json['gender'];
    dateOfBirth = json['dateOfBirth'];
    imageUrl = json['imageUrl'];
    otpString = json['otpString'];
    bankTransferOtp = json['bankTransferOtp'];
    unseenNotificationCount = json['unseenNotificationCount'];
    idtype = json['idtype'];
    idnumber = json['idnumber'];
    isEtellerEnabled = json['isEtellerEnabled'];
    registered = json['registered'];
  }

  String? fullName;
  String? addressOne;
  @primaryKey
  String mobileNumber = "";
  String? firstName;
  String? addressTwo;
  String? middleName;
  String? lastName;
  String? city;
  String? state;
  String? email;
  String? bank;
  String? bankBranch;
  bool? alertType;
  bool? mobileBanking;
  bool? smsService;
  String? bankBranchCode;
  bool? appVerification;
  bool? beneficiaryFlag;
  String? deviceToken;
  String? bankCode;
  List<AccountDetail>? accountDetail;
  int? oauthTokenCount;
  bool? firebaseToken;
  String? gender;
  String? dateOfBirth;
  String? imageUrl;
  String? otpString;
  bool? bankTransferOtp;
  int? unseenNotificationCount;
  String? idtype;
  String? idnumber;
  String? isEtellerEnabled;
  bool? registered;

  CustomerDetails copyWith({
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
    int? oauthTokenCount,
    bool? firebaseToken,
    String? gender,
    String? dateOfBirth,
    String? imageUrl,
    String? otpString,
    bool? bankTransferOtp,
    int? unseenNotificationCount,
    String? idtype,
    String? idnumber,
    String? isEtellerEnabled,
    bool? registered,
  }) =>
      CustomerDetails(
        fullName: fullName ?? this.fullName,
        addressOne: addressOne ?? this.addressOne,
        mobileNumber: mobileNumber ?? this.mobileNumber,
        firstName: firstName ?? this.firstName,
        addressTwo: addressTwo ?? this.addressTwo,
        middleName: middleName ?? this.middleName,
        lastName: lastName ?? this.lastName,
        city: city ?? this.city,
        state: state ?? this.state,
        email: email ?? this.email,
        bank: bank ?? this.bank,
        bankBranch: bankBranch ?? this.bankBranch,
        alertType: alertType ?? this.alertType,
        mobileBanking: mobileBanking ?? this.mobileBanking,
        smsService: smsService ?? this.smsService,
        bankBranchCode: bankBranchCode ?? this.bankBranchCode,
        appVerification: appVerification ?? this.appVerification,
        beneficiaryFlag: beneficiaryFlag ?? this.beneficiaryFlag,
        deviceToken: deviceToken ?? this.deviceToken,
        bankCode: bankCode ?? this.bankCode,
        accountDetail: accountDetail ?? this.accountDetail,
        oauthTokenCount: oauthTokenCount ?? this.oauthTokenCount,
        firebaseToken: firebaseToken ?? this.firebaseToken,
        gender: gender ?? this.gender,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        imageUrl: imageUrl ?? this.imageUrl,
        otpString: otpString ?? this.otpString,
        bankTransferOtp: bankTransferOtp ?? this.bankTransferOtp,
        unseenNotificationCount: unseenNotificationCount ?? this.unseenNotificationCount,
        idtype: idtype ?? this.idtype,
        idnumber: idnumber ?? this.idnumber,
        isEtellerEnabled: isEtellerEnabled ?? this.isEtellerEnabled,
        registered: registered ?? this.registered,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['fullName'] = fullName;
    map['addressOne'] = addressOne;
    map['mobileNumber'] = mobileNumber;
    map['firstName'] = firstName;
    map['addressTwo'] = addressTwo;
    map['middleName'] = middleName;
    map['lastName'] = lastName;
    map['city'] = city;
    map['state'] = state;
    map['email'] = email;
    map['bank'] = bank;
    map['bankBranch'] = bankBranch;
    map['alertType'] = alertType;
    map['mobileBanking'] = mobileBanking;
    map['smsService'] = smsService;
    map['bankBranchCode'] = bankBranchCode;
    map['appVerification'] = appVerification;
    map['beneficiaryFlag'] = beneficiaryFlag;
    map['deviceToken'] = deviceToken;
    map['bankCode'] = bankCode;
    if (accountDetail != null) {
      map['accountDetail'] = accountDetail?.map((v) => v.toJson()).toList();
    }
    map['oauthTokenCount'] = oauthTokenCount;
    map['firebaseToken'] = firebaseToken;
    map['gender'] = gender;
    map['dateOfBirth'] = dateOfBirth;
    map['imageUrl'] = imageUrl;
    map['otpString'] = otpString;
    map['bankTransferOtp'] = bankTransferOtp;
    map['unseenNotificationCount'] = unseenNotificationCount;
    map['idtype'] = idtype;
    map['idnumber'] = idnumber;
    map['isEtellerEnabled'] = isEtellerEnabled;
    map['registered'] = registered;
    return map;
  }
}

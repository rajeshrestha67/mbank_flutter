import 'package:floor/floor.dart';

@entity
class AccountDetail {
  AccountDetail({
    this.interestRate,
    this.accountType,
    this.branchName,
    this.accruedInterest,
    this.accountNumber,
    this.accountHolderName,
    this.availableBalance,
    this.branchCode,
    this.mainCode,
    this.minimumBalance,
    this.clientCode,
    this.actualBalance,
    this.mobileBanking,
    this.sms,
    this.id,
    this.primary,
  });

  AccountDetail.fromJson(dynamic json) {
    interestRate = json['interestRate'];
    accountType = json['accountType'];
    branchName = json['branchName'];
    accruedInterest = json['accruedInterest'];
    accountNumber = json['accountNumber'];
    accountHolderName = json['accountHolderName'];
    availableBalance = json['availableBalance'];
    branchCode = json['branchCode'];
    mainCode = json['mainCode'];
    minimumBalance = json['minimumBalance'];
    clientCode = json['clientCode'];
    actualBalance = json['actualBalance'];
    mobileBanking = json['mobileBanking'];
    sms = json['sms'];
    id = json['id'];
    primary = json['primary'];
  }

  String? interestRate;
  String? accountType;
  String? branchName;
  String? accruedInterest;
  String? accountNumber;
  String? accountHolderName;
  String? availableBalance;
  String? branchCode;
  String? mainCode;
  String? minimumBalance;
  String? clientCode;
  String? actualBalance;
  String? mobileBanking;
  String? sms;
  @primaryKey
  String? id;
  String? primary;

  AccountDetail copyWith({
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
  }) =>
      AccountDetail(
        interestRate: interestRate ?? this.interestRate,
        accountType: accountType ?? this.accountType,
        branchName: branchName ?? this.branchName,
        accruedInterest: accruedInterest ?? this.accruedInterest,
        accountNumber: accountNumber ?? this.accountNumber,
        accountHolderName: accountHolderName ?? this.accountHolderName,
        availableBalance: availableBalance ?? this.availableBalance,
        branchCode: branchCode ?? this.branchCode,
        mainCode: mainCode ?? this.mainCode,
        minimumBalance: minimumBalance ?? this.minimumBalance,
        clientCode: clientCode ?? this.clientCode,
        actualBalance: actualBalance ?? this.actualBalance,
        mobileBanking: mobileBanking ?? this.mobileBanking,
        sms: sms ?? this.sms,
        id: id ?? this.id,
        primary: primary ?? this.primary,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['interestRate'] = interestRate;
    map['accountType'] = accountType;
    map['branchName'] = branchName;
    map['accruedInterest'] = accruedInterest;
    map['accountNumber'] = accountNumber;
    map['accountHolderName'] = accountHolderName;
    map['availableBalance'] = availableBalance;
    map['branchCode'] = branchCode;
    map['mainCode'] = mainCode;
    map['minimumBalance'] = minimumBalance;
    map['clientCode'] = clientCode;
    map['actualBalance'] = actualBalance;
    map['mobileBanking'] = mobileBanking;
    map['sms'] = sms;
    map['id'] = id;
    map['primary'] = primary;
    return map;
  }
}

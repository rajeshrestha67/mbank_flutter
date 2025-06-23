import 'package:floor/floor.dart';

@entity
class ShareDetails {
  ShareDetails({
    this.profileId,
    this.creationDateNP,
    this.accountNumber,
    this.balance,
    this.kittaNumber,
  });

  ShareDetails.fromJson(dynamic json) {
    profileId = json['profileId'];
    creationDateNP = json['creationDateNP'];
    accountNumber = json['accountNumber'];
    balance = json['balance'];
    kittaNumber = json['kittaNumber'];
  }

  String? profileId;
  String? creationDateNP;

  @primaryKey
  String? accountNumber;
  String? balance;
  String? kittaNumber;

  // String? get profileId =>  profileId;
  // String? get creationDateNP =>  creationDateNP;
  // String? get accountNumber =>  accountNumber;
  // String? get balance =>  balance;
  // String? get kittaNumber =>  kittaNumber;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['profileId'] = profileId;
    map['creationDateNP'] = creationDateNP;
    map['accountNumber'] = accountNumber;
    map['balance'] = balance;
    map['kittaNumber'] = kittaNumber;
    return map;
  }
}

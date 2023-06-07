// import 'dart:convert';
//
// import 'package:floor/floor.dart';
//
// import '../../../network/apiResponse/AccountResponse.dart';
//
// class AccountDetailTypeConverter
//     extends TypeConverter<List<AccountDetails>?, String> {
//   String accountsList = 'accountsList';
//
//   @override
//   List<AccountDetails>? decode(String databaseValue) {
//     final jsonFile = json.decode(databaseValue);
//     Iterable iterable = json.decode(databaseValue);
//     List<AccountDetails> accountDetailList = [];
//     /* accountDetailList = List.from(jsonFile[accountsList])
//         .map((e) => AccountDetails.fromMap(jsonDecode(e)))
//         .toList();*/
//
//     accountDetailList = List<AccountDetails>.from(
//         iterable.map((e) => AccountDetails.fromJson(e)));
//     return accountDetailList;
//   }
//
//   @override
//   String encode(List<AccountDetails>? value) {
//     final data = <String, dynamic>{};
//     data.addAll({accountsList: value});
//     return json.encode(data);
//   }
// }

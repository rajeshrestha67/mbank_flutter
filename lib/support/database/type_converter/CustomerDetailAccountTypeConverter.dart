import 'dart:convert';

import 'package:floor/floor.dart';

import '../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';

class CustomerDetailAccountTypeConverter
    extends TypeConverter<List<AccountDetail>?, String> {
  String accountList = 'accountList';

  @override
  List<AccountDetail>? decode(String databaseValue) {
    Iterable i = json.decode(databaseValue);
    List<AccountDetail> accounts =
    List<AccountDetail>.from(i.map((e) => AccountDetail.fromJson(e)));
    return accounts;
  }

  @override
  String encode(List<AccountDetail>? value) {
    List<Map<String, dynamic>> jsonData =
    value!.map((element) => element.toJson()).toList();
    String jsonString = jsonEncode(jsonData);
    return jsonString;
  }
}

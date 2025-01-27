import 'TransactionHistoryResponseTransactionList.dart';

class TransactionHistoryResponseDetails {
  TransactionHistoryResponseDetails({
      this.lastPage, 
      this.transactionList, 
      this.currentPage,});

  TransactionHistoryResponseDetails.fromJson(dynamic json) {
    lastPage = json['lastPage'];
    if (json['transactionList'] != null) {
      transactionList = [];
      json['transactionList'].forEach((v) {
        transactionList?.add(TransactionHistoryResponseTransactionList.fromJson(v));
      });
    }
    currentPage = json['currentPage'];
  }
  int? lastPage;
  List<TransactionHistoryResponseTransactionList>? transactionList;
  int? currentPage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['lastPage'] = lastPage;
    if (transactionList != null) {
      map['transactionList'] = transactionList?.map((v) => v.toJson()).toList();
    }
    map['currentPage'] = currentPage;
    return map;
  }

}
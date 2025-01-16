class LoanAppResponseDetails {
  LoanAppResponseDetails({
      this.title, 
      this.info, 
      this.bankId, 
      this.id, 
      this.bank, 
      this.smartLoan,});

  LoanAppResponseDetails.fromJson(dynamic json) {
    title = json['title'];
    info = json['info'];
    bankId = json['bankId'];
    id = json['id'];
    bank = json['bank'];
    smartLoan = json['smartLoan'];
  }
  String? title;
  String? info;
  dynamic bankId;
  dynamic id;
  dynamic bank;
  bool? smartLoan;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['info'] = info;
    map['bankId'] = bankId;
    map['id'] = id;
    map['bank'] = bank;
    map['smartLoan'] = smartLoan;
    return map;
  }

}
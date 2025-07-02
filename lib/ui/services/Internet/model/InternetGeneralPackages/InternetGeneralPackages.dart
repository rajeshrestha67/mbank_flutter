class InternetGeneralPackages {
  InternetGeneralPackages({
      this.id, 
      this.amount, 
      this.currency, 
      this.text, 
      this.label,});

  InternetGeneralPackages.fromJson(dynamic json) {
    id = json['id'];
    amount = json['amount'];
    currency = json['currency'];
    text = json['text'];
    label = json['label'];
  }
  String? id;
  String? amount;
  String? currency;
  String? text;
  String? label;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['amount'] = amount;
    map['currency'] = currency;
    map['text'] = text;
    map['label'] = label;
    return map;
  }

}
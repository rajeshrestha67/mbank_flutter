class ServiceAppResponseDetails {
  ServiceAppResponseDetails({
      this.title, 
      this.info, 
      this.bankId, 
      this.bank, 
      this.id, 
      this.type,});

  ServiceAppResponseDetails.fromJson(dynamic json) {
    title = json['title'];
    info = json['info'];
    bankId = json['bankId'];
    bank = json['bank'];
    id = json['id'];
    type = json['type'];
  }
  String? title;
  String? info;
  dynamic bankId;
  String? bank;
  dynamic id;
  String? type;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['info'] = info;
    map['bankId'] = bankId;
    map['bank'] = bank;
    map['id'] = id;
    map['type'] = type;
    return map;
  }

}
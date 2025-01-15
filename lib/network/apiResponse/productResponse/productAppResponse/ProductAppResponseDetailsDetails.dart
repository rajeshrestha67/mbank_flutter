class ProductAppResponseDetails {
  ProductAppResponseDetails({
      this.title, 
      this.info, 
      this.bankId, 
      this.id,});

  ProductAppResponseDetails.fromJson(dynamic json) {
    title = json['title'];
    info = json['info'];
    bankId = json['bankId'];
    id = json['id'];
  }
  String? title;
  String? info;
  dynamic bankId;
  dynamic id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['info'] = info;
    map['bankId'] = bankId;
    map['id'] = id;
    return map;
  }

}
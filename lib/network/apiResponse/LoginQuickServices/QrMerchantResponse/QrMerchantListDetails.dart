class QrMerchantListDetails {
  QrMerchantListDetails({
      this.id, 
      this.merchantName, 
      this.address, 
      this.created,});

  QrMerchantListDetails.fromJson(dynamic json) {
    id = json['id'];
    merchantName = json['merchantName'];
    address = json['address'];
    created = json['created'];
  }
  int? id;
  String? merchantName;
  String? address;
  String? created;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['merchantName'] = merchantName;
    map['address'] = address;
    map['created'] = created;
    return map;
  }

}
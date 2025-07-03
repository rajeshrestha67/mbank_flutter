class CgInternetPackagesDetailPlanList {
  CgInternetPackagesDetailPlanList({
      this.amount, 
      this.description, 
      this.planName, 
      this.primarySpeed, 
      this.volumeQuota, 
      this.validity, 
      this.hashValue,});

  CgInternetPackagesDetailPlanList.fromJson(dynamic json) {
    amount = json['amount'];
    description = json['description'];
    planName = json['planName'];
    primarySpeed = json['primarySpeed'];
    volumeQuota = json['volumeQuota'];
    validity = json['validity'];
    hashValue = json['hashValue'];
  }
  String? amount;
  String? description;
  String? planName;
  String? primarySpeed;
  String? volumeQuota;
  String? validity;
  String? hashValue;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['amount'] = amount;
    map['description'] = description;
    map['planName'] = planName;
    map['primarySpeed'] = primarySpeed;
    map['volumeQuota'] = volumeQuota;
    map['validity'] = validity;
    map['hashValue'] = hashValue;
    return map;
  }

}
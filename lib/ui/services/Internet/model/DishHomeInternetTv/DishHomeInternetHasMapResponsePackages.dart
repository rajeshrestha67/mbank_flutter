class DishHomeInternetHasMapResponsePackages {
  DishHomeInternetHasMapResponsePackages({
      this.price, 
      this.bonus, 
      this.durationType, 
      this.isRegular, 
      this.description, 
      this.idx,});

  DishHomeInternetHasMapResponsePackages.fromJson(dynamic json) {
    price = json['price'];
    bonus = json['bonus'];
    durationType = json['duration_type'];
    isRegular = json['is_regular'];
    description = json['description'];
    idx = json['idx'];
  }
  String? price;
  String? bonus;
  String? durationType;
  String? isRegular;
  String? description;
  String? idx;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['price'] = price;
    map['bonus'] = bonus;
    map['duration_type'] = durationType;
    map['is_regular'] = isRegular;
    map['description'] = description;
    map['idx'] = idx;
    return map;
  }

}
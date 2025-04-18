class DistrictDetails {
  DistrictDetails({
      this.id, 
      this.created, 
      this.lastModified, 
      this.version, 
      this.name, 
      this.isNew,});

  DistrictDetails.fromJson(dynamic json) {
    id = json['id'];
    created = json['created'];
    lastModified = json['lastModified'];
    version = json['version'];
    name = json['name'];
    isNew = json['new'];
  }
  int? id;
  int? created;
  dynamic lastModified;
  int? version;
  String? name;
  bool? isNew;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['created'] = created;
    map['lastModified'] = lastModified;
    map['version'] = version;
    map['name'] = name;
    map['new'] = isNew;
    return map;
  }

}
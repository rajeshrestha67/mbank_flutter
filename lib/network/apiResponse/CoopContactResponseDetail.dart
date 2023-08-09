class CoopContactResponseDetail {
  CoopContactResponseDetail({
    this.id,
    this.created,
    this.lastModified,
    this.version,
    this.contactNumber,
    this.facebookUrl,
    this.registerUrl,
    this.email,
    this.web,
    this.address,
    this.bankId,
    this.bankName,
    this.ibankHost,
    this.ibankingPrimaryColor,
    this.ibankingSecondaryColor,
    this.ibankingTertiaryColor,
    this.new1,
  });

  CoopContactResponseDetail.fromJson(dynamic json) {
    id = json['id'];
    created = json['created'];
    lastModified = json['lastModified'];
    version = json['version'];
    contactNumber = json['contactNumber'];
    facebookUrl = json['facebookUrl'];
    registerUrl = json['registerUrl'];
    email = json['email'];
    web = json['web'];
    address = json['address'];
    bankId = json['bankId'];
    bankName = json['bankName'];
    ibankHost = json['ibankHost'];
    ibankingPrimaryColor = json['ibankingPrimaryColor'];
    ibankingSecondaryColor = json['ibankingSecondaryColor'];
    ibankingTertiaryColor = json['ibankingTertiaryColor'];
    new1 = json['new'];
  }

  int? id;
  dynamic created;
  dynamic lastModified;
  int? version;
  String? contactNumber;
  String? facebookUrl;
  dynamic registerUrl;
  String? email;
  String? web;
  String? address;
  int? bankId;
  String? bankName;
  String? ibankHost;
  String? ibankingPrimaryColor;
  String? ibankingSecondaryColor;
  dynamic ibankingTertiaryColor;
  bool? new1;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['created'] = created;
    map['lastModified'] = lastModified;
    map['version'] = version;
    map['contactNumber'] = contactNumber;
    map['facebookUrl'] = facebookUrl;
    map['registerUrl'] = registerUrl;
    map['email'] = email;
    map['web'] = web;
    map['address'] = address;
    map['bankId'] = bankId;
    map['bankName'] = bankName;
    map['ibankHost'] = ibankHost;
    map['ibankingPrimaryColor'] = ibankingPrimaryColor;
    map['ibankingSecondaryColor'] = ibankingSecondaryColor;
    map['ibankingTertiaryColor'] = ibankingTertiaryColor;
    map['new'] = new1;
    return map;
  }
}

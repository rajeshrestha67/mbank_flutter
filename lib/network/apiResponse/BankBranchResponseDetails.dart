
class BankBranchResponseDetails {
  BankBranchResponseDetails({
    int? id,
    String? name,
    String? address,
    String? branchCode,
    String? bank,
    String? city,
    bool? checker,
    bool? maker,
    String? state,
    int? bankId,
    String? bankCode,
    String? cbsBranchCode,
    String? email,
    String? branchId,
    String? latitude,
    String? longitude,
    String? info,
    String? nchl,
    String? fax,
    String? telephoneNumber,
    String? branchManager,
    String? createdDate,}){
    _id = id;
    _name = name;
    _address = address;
    _branchCode = branchCode;
    _bank = bank;
    _city = city;
    _checker = checker;
    _maker = maker;
    _state = state;
    _bankId = bankId;
    _bankCode = bankCode;
    _cbsBranchCode = cbsBranchCode;
    _email = email;
    _branchId = branchId;
    _latitude = latitude;
    _longitude = longitude;
    _info = info;
    _nchl = nchl;
    _fax = fax;
    _telephoneNumber = telephoneNumber;
    _branchManager = branchManager;
    _createdDate = createdDate;
  }

  BankBranchResponseDetails.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _address = json['address'];
    _branchCode = json['branchCode'];
    _bank = json['bank'];
    _city = json['city'];
    _checker = json['checker'];
    _maker = json['maker'];
    _state = json['state'];
    _bankId = json['bankId'];
    _bankCode = json['bankCode'];
    _cbsBranchCode = json['cbsBranchCode'];
    _email = json['email'];
    _branchId = json['branchId'];
    _latitude = json['latitude'];
    _longitude = json['longitude'];
    _info = json['info'];
    _nchl = json['nchl'];
    _fax = json['fax'];
    _telephoneNumber = json['telephoneNumber'];
    _branchManager = json['branchManager'];
    _createdDate = json['createdDate'];
  }
  int? _id;
  String? _name;
  String? _address;
  String? _branchCode;
  String? _bank;
  String? _city;
  bool? _checker;
  bool? _maker;
  String? _state;
  int? _bankId;
  String? _bankCode;
  String? _cbsBranchCode;
  String? _email;
  String? _branchId;
  String? _latitude;
  String? _longitude;
  String? _info;
  String? _nchl;
  String? _fax;
  String? _telephoneNumber;
  String? _branchManager;
  String? _createdDate;
  BankBranchResponseDetails copyWith({  int? id,
    String? name,
    String? address,
    String? branchCode,
    String? bank,
    String? city,
    bool? checker,
    bool? maker,
    String? state,
    int? bankId,
    String? bankCode,
    String? cbsBranchCode,
    String? email,
    String? branchId,
    String? latitude,
    String? longitude,
    String? info,
    String? nchl,
    String? fax,
    String? telephoneNumber,
    String? branchManager,
    String? createdDate,
  }) => BankBranchResponseDetails(  id: id ?? _id,
    name: name ?? _name,
    address: address ?? _address,
    branchCode: branchCode ?? _branchCode,
    bank: bank ?? _bank,
    city: city ?? _city,
    checker: checker ?? _checker,
    maker: maker ?? _maker,
    state: state ?? _state,
    bankId: bankId ?? _bankId,
    bankCode: bankCode ?? _bankCode,
    cbsBranchCode: cbsBranchCode ?? _cbsBranchCode,
    email: email ?? _email,
    branchId: branchId ?? _branchId,
    latitude: latitude ?? _latitude,
    longitude: longitude ?? _longitude,
    info: info ?? _info,
    nchl: nchl ?? _nchl,
    fax: fax ?? _fax,
    telephoneNumber: telephoneNumber ?? _telephoneNumber,
    branchManager: branchManager ?? _branchManager,
    createdDate: createdDate ?? _createdDate,
  );
  int? get id => _id;
  String? get name => _name;
  String? get address => _address;
  String? get branchCode => _branchCode;
  String? get bank => _bank;
  String? get city => _city;
  bool? get checker => _checker;
  bool? get maker => _maker;
  String? get state => _state;
  int? get bankId => _bankId;
  String? get bankCode => _bankCode;
  String? get cbsBranchCode => _cbsBranchCode;
  String? get email => _email;
  String? get branchId => _branchId;
  String? get latitude => _latitude;
  String? get longitude => _longitude;
  String? get info => _info;
  String? get nchl => _nchl;
  String? get fax => _fax;
  String? get telephoneNumber => _telephoneNumber;
  String? get branchManager => _branchManager;
  String? get createdDate => _createdDate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['address'] = _address;
    map['branchCode'] = _branchCode;
    map['bank'] = _bank;
    map['city'] = _city;
    map['checker'] = _checker;
    map['maker'] = _maker;
    map['state'] = _state;
    map['bankId'] = _bankId;
    map['bankCode'] = _bankCode;
    map['cbsBranchCode'] = _cbsBranchCode;
    map['email'] = _email;
    map['branchId'] = _branchId;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    map['info'] = _info;
    map['nchl'] = _nchl;
    map['fax'] = _fax;
    map['telephoneNumber'] = _telephoneNumber;
    map['branchManager'] = _branchManager;
    map['createdDate'] = _createdDate;
    return map;
  }

}
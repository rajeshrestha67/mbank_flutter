class QrPayload {
  final String code;
  final String mobileNumber;
  final String name;
  final String email;

  QrPayload({
    required this.code,
    required this.mobileNumber,
    required this.name,
    required this.email,
  });

  factory QrPayload.fromJson(Map<String, dynamic> json) {
    return QrPayload(
        code: json['code'],
        mobileNumber: json['mobileNumber'],
        name: json['name'],
        email: json['email']);
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['mobileNumber'] = mobileNumber;
    map['name'] = name;
    map['email'] = email;
    return map;
  }
}

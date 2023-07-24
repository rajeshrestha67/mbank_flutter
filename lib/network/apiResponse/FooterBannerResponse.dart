class FooterBannerResponse {
  FooterBannerResponse({
    String? status,
    String? code,
    String? message,
    List<String>? details,
    List<FooterBannerDetail>? detail,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
  }

  FooterBannerResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    _details = json['details'] != null ? json['details'].cast<String>() : [];
    if (json['detail'] != null) {
      _detail = [];
      json['detail'].forEach((v) {
        _detail?.add(FooterBannerDetail.fromJson(v));
      });
    }
  }

  String? _status;
  String? _code;
  String? _message;
  List<String>? _details;
  List<FooterBannerDetail>? _detail;

  String? get status => _status;

  String? get code => _code;

  String? get message => _message;

  List<String>? get details => _details;

  List<FooterBannerDetail>? get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    map['details'] = _details;
    if (_detail != null) {
      map['detail'] = _detail?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class FooterBannerDetail {
  FooterBannerDetail({
    int? id,
    String? image,
    String? status,
    int? placement,
  }) {
    _id = id;
    _image = image;
    _status = status;
    _placement = placement;
  }

  FooterBannerDetail.fromJson(dynamic json) {
    _id = json['id'];
    _image = json['image'];
    _status = json['status'];
    _placement = json['placement'];
  }

  int? _id;
  String? _image;
  String? _status;
  int? _placement;

  int? get id => _id;

  String? get image => _image;

  String? get status => _status;

  int? get placement => _placement;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['image'] = _image;
    map['status'] = _status;
    map['placement'] = _placement;
    return map;
  }

}
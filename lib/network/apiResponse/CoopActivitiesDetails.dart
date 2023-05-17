/// status : "M0000"
/// code : "M0000"
/// message : "Detail fetched"
/// details : [{"coopDetailType":"Notice","title":"new_notification_2023-05-05","url":"/mbank/coopDetails/ICFC/ef93eeb5-af3c-43c8-9fcd-b3e1741a3cec.jpg"},{"coopDetailType":"Notice","title":"notification1","url":"/mbank/coopDetails/ICFC/6fedadf8-22cd-49be-ab02-78fe3f9ab03a."},{"coopDetailType":"Activities","title":"Coop Information","url":"/mbank/coopDetails/ICFC/b5773d7f-dfb7-4574-aa29-db02d96e9a9c.jpeg"},{"coopDetailType":"Calender","title":"coopcalender","url":"/mbank/coopDetails/ICFC/492707c5-0d43-40ab-8ef1-e23e9acaf417.pdf"},{"coopDetailType":"Activities","title":"Activities_1","url":"/mbank/coopDetails/ICFC/2dbf21ce-d99b-4315-8660-0b81b23cce75.png"}]

class CoopActivitiesDetails {
  CoopActivitiesDetails({
    String? status,
    String? code,
    String? message,
    List<Details>? details,
  }) {
    _status = status;
    _code = code;
    _message = message;
    _details = details;
  }

  CoopActivitiesDetails.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(Details.fromJson(v));
      });
    }
  }

  String? _status;
  String? _code;
  String? _message;
  List<Details>? _details;

  CoopActivitiesDetails copyWith({
    String? status,
    String? code,
    String? message,
    List<Details>? details,
  }) =>
      CoopActivitiesDetails(
        status: status ?? _status,
        code: code ?? _code,
        message: message ?? _message,
        details: details ?? _details,
      );

  String? get status => _status;

  String? get code => _code;

  String? get message => _message;

  List<Details>? get details => _details;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

/// coopDetailType : "Notice"
/// title : "new_notification_2023-05-05"
/// url : "/mbank/coopDetails/ICFC/ef93eeb5-af3c-43c8-9fcd-b3e1741a3cec.jpg"

class Details {
  Details({
    String? coopDetailType,
    String? title,
    String? url,
  }) {
    _coopDetailType = coopDetailType;
    _title = title;
    _url = url;
  }

  Details.fromJson(dynamic json) {
    _coopDetailType = json['coopDetailType'];
    _title = json['title'];
    _url = json['url'];
  }

  String? _coopDetailType;
  String? _title;
  String? _url;

  Details copyWith({
    String? coopDetailType,
    String? title,
    String? url,
  }) =>
      Details(
        coopDetailType: coopDetailType ?? _coopDetailType,
        title: title ?? _title,
        url: url ?? _url,
      );

  String? get coopDetailType => _coopDetailType;

  String? get title => _title;

  String? get url => _url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['coopDetailType'] = _coopDetailType;
    map['title'] = _title;
    map['url'] = _url;
    return map;
  }
}

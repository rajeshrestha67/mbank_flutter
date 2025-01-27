/// responseStatus : "SUCCESS"
/// message : "PDF Generated Successfully."
/// refresh : null
/// detail : {"URL":"/exportedpdf/Receipt/173761599486220747123508138663421.pdf"}
/// details : null
/// status : "Success"

class FetchPdfResponse {
  FetchPdfResponse({
      String? responseStatus, 
      String? message, 
      dynamic refresh, 
      Detail? detail, 
      dynamic details, 
      String? status,}){
    _responseStatus = responseStatus;
    _message = message;
    _refresh = refresh;
    _detail = detail;
    _details = details;
    _status = status;
}

  FetchPdfResponse.fromJson(dynamic json) {
    _responseStatus = json['responseStatus'];
    _message = json['message'];
    _refresh = json['refresh'];
    _detail = json['detail'] != null ? Detail.fromJson(json['detail']) : null;
    _details = json['details'];
    _status = json['status'];
  }
  String? _responseStatus;
  String? _message;
  dynamic _refresh;
  Detail? _detail;
  dynamic _details;
  String? _status;
FetchPdfResponse copyWith({  String? responseStatus,
  String? message,
  dynamic refresh,
  Detail? detail,
  dynamic details,
  String? status,
}) => FetchPdfResponse(  responseStatus: responseStatus ?? _responseStatus,
  message: message ?? _message,
  refresh: refresh ?? _refresh,
  detail: detail ?? _detail,
  details: details ?? _details,
  status: status ?? _status,
);
  String? get responseStatus => _responseStatus;
  String? get message => _message;
  dynamic get refresh => _refresh;
  Detail? get detail => _detail;
  dynamic get details => _details;
  String? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['responseStatus'] = _responseStatus;
    map['message'] = _message;
    map['refresh'] = _refresh;
    if (_detail != null) {
      map['detail'] = _detail?.toJson();
    }
    map['details'] = _details;
    map['status'] = _status;
    return map;
  }

}

/// URL : "/exportedpdf/Receipt/173761599486220747123508138663421.pdf"

class Detail {
  Detail({
      String? url,}){
    _url = url;
}

  Detail.fromJson(dynamic json) {
    _url = json['URL'];
  }
  String? _url;
Detail copyWith({  String? url,
}) => Detail(  url: url ?? _url,
);
  String? get url => _url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['URL'] = _url;
    return map;
  }

}
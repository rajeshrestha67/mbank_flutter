import 'CoopBranchResponseDetails.dart';

/// status : "Success"
/// code : "M0000"
/// message : "Forex Retrieved Successfully."
/// details : [{"Date":"2024-06-25","BaseCurrency":"Indian Rupee","TargetCurrency":"NPR","BaseValue":"100","TargetBuy":"160.00","TargetSell":"160.15"},{"Date":"2024-06-25","BaseCurrency":"U.S. Dollar","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"133.24","TargetSell":"133.84"},{"Date":"2024-06-25","BaseCurrency":"European Euro","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"142.95","TargetSell":"143.59"},{"Date":"2024-06-25","BaseCurrency":"UK Pound Sterling","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"168.71","TargetSell":"169.47"},{"Date":"2024-06-25","BaseCurrency":"Swiss Franc","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"149.17","TargetSell":"149.84"},{"Date":"2024-06-25","BaseCurrency":"Australian Dollar","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"88.54","TargetSell":"88.94"},{"Date":"2024-06-25","BaseCurrency":"Canadian Dollar","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"97.40","TargetSell":"97.84"},{"Date":"2024-06-25","BaseCurrency":"Singapore Dollar","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"98.47","TargetSell":"98.91"},{"Date":"2024-06-25","BaseCurrency":"Japanese Yen","TargetCurrency":"NPR","BaseValue":"10","TargetBuy":"8.35","TargetSell":"8.39"},{"Date":"2024-06-25","BaseCurrency":"Chinese Yuan","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"18.35","TargetSell":"18.44"},{"Date":"2024-06-25","BaseCurrency":"Saudi Arabian Riyal","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"35.52","TargetSell":"35.68"},{"Date":"2024-06-25","BaseCurrency":"Qatari Riyal","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"36.55","TargetSell":"36.71"},{"Date":"2024-06-25","BaseCurrency":"Thai Baht","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"3.63","TargetSell":"3.65"},{"Date":"2024-06-25","BaseCurrency":"UAE Dirham","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"36.28","TargetSell":"36.44"},{"Date":"2024-06-25","BaseCurrency":"Malaysian Ringgit","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"28.28","TargetSell":"28.41"},{"Date":"2024-06-25","BaseCurrency":"South Korean Won","TargetCurrency":"NPR","BaseValue":"100","TargetBuy":"9.60","TargetSell":"9.64"},{"Date":"2024-06-25","BaseCurrency":"Swedish Kroner","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"12.69","TargetSell":"12.75"},{"Date":"2024-06-25","BaseCurrency":"Danish Kroner","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"19.16","TargetSell":"19.25"},{"Date":"2024-06-25","BaseCurrency":"Hong Kong Dollar","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"17.07","TargetSell":"17.14"},{"Date":"2024-06-25","BaseCurrency":"Kuwaity Dinar","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"434.42","TargetSell":"436.37"},{"Date":"2024-06-25","BaseCurrency":"Bahrain Dinar","TargetCurrency":"NPR","BaseValue":"1","TargetBuy":"353.45","TargetSell":"355.05"}]
/// detail : null

class CoopBranchResponse {
  CoopBranchResponse({
      String? status, 
      String? code, 
      String? message, 
      List<CoopBranchResponseDetails>? details,
      dynamic detail,}){
    _status = status;
    _code = code;
    _message = message;
    _details = details;
    _detail = detail;
}

  CoopBranchResponse.fromJson(dynamic json) {
    _status = json['status'];
    _code = json['code'];
    _message = json['message'];
    if (json['details'] != null) {
      _details = [];
      json['details'].forEach((v) {
        _details?.add(CoopBranchResponseDetails.fromJson(v));
      });
    }
    _detail = json['detail'];
  }
  String? _status;
  String? _code;
  String? _message;
  List<CoopBranchResponseDetails>? _details;
  dynamic _detail;
CoopBranchResponse copyWith({  String? status,
  String? code,
  String? message,
  List<CoopBranchResponseDetails>? details,
  dynamic detail,
}) => CoopBranchResponse(  status: status ?? _status,
  code: code ?? _code,
  message: message ?? _message,
  details: details ?? _details,
  detail: detail ?? _detail,
);
  String? get status => _status;
  String? get code => _code;
  String? get message => _message;
  List<CoopBranchResponseDetails>? get details => _details;
  dynamic get detail => _detail;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['code'] = _code;
    map['message'] = _message;
    if (_details != null) {
      map['details'] = _details?.map((v) => v.toJson()).toList();
    }
    map['detail'] = _detail;
    return map;
  }

}

class DishHomeInternetDetailsHashResponse {
  DishHomeInternetDetailsHashResponse({
      this.resultMessage, 
      this.status,});

  DishHomeInternetDetailsHashResponse.fromJson(dynamic json) {
    resultMessage = json['Result Message'];
    status = json['status'];
  }
  String? resultMessage;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Result Message'] = resultMessage;
    map['status'] = status;
    return map;
  }

}
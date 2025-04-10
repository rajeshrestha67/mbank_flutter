class DataPackHashResponse {
  DataPackHashResponse({
      this.resultMessage, 
      this.status,});

  DataPackHashResponse.fromJson(dynamic json) {
    resultMessage = json['Result Message'];
    status = json['status'];
  }
  dynamic resultMessage;
  String? status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Result Message'] = resultMessage;
    map['status'] = status;
    return map;
  }

}
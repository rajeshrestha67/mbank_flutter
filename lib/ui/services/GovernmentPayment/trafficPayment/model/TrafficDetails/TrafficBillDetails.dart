import 'TrafficBillHashResponse.dart';

class TrafficBillDetails {
  TrafficBillDetails({
      this.hashResponse,
    this.hashMapResponse,
  });
  TrafficBillHashResponse? hashResponse;
  Map<String, String>? hashMapResponse;

  TrafficBillDetails.fromJson(Map<String, dynamic> json) {
    final rawHash = json['hashResponse'];

    if (rawHash is Map<String, dynamic>) {
      hashResponse = TrafficBillHashResponse.fromJson(rawHash);

      hashMapResponse = rawHash.map((key, value) =>
          MapEntry(key.toString(), value.toString()));
    }
  }
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (hashResponse != null) {
      map['hashResponse'] = hashResponse?.toJson();
    }
    return map;
  }

}
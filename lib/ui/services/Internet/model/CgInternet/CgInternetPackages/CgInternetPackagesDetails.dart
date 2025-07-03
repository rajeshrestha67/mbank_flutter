import 'CgInternetPackagesDetailPlanList.dart';

class CgInternetPackagesDetails {
  CgInternetPackagesDetails({
      this.requestId, 
      this.planList, 
      this.returnCode, 
      this.returnMessage,});

  CgInternetPackagesDetails.fromJson(dynamic json) {
    requestId = json['requestId'];
    if (json['planList'] != null) {
      planList = [];
      json['planList'].forEach((v) {
        planList?.add(CgInternetPackagesDetailPlanList.fromJson(v));
      });
    }
    returnCode = json['returnCode'];
    returnMessage = json['returnMessage'];
  }
  String? requestId;
  List<CgInternetPackagesDetailPlanList>? planList;
  dynamic returnCode;
  dynamic returnMessage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['requestId'] = requestId;
    if (planList != null) {
      map['planList'] = planList?.map((v) => v.toJson()).toList();
    }
    map['returnCode'] = returnCode;
    map['returnMessage'] = returnMessage;
    return map;
  }

}
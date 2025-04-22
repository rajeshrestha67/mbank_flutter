import 'NotificatioinInboxDetail.dart';

class NotificationInboxResponse {
  NotificationInboxResponse({
      this.responseStatus, 
      this.message, 
      this.refresh, 
      this.detail, 
      this.details, 
      this.status,});

  NotificationInboxResponse.fromJson(dynamic json) {
    responseStatus = json['responseStatus'];
    message = json['message'];
    refresh = json['refresh'];
    if (json['detail'] != null) {
      detail = [];
      json['detail'].forEach((v) {
        detail?.add(NotificatioinInboxDetail.fromJson(v));
      });
    }
    details = json['details'];
    status = json['status'];
  }
  String? responseStatus;
  String? message;
  dynamic refresh;
  List<NotificatioinInboxDetail>? detail;
  dynamic details;
  dynamic status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['responseStatus'] = responseStatus;
    map['message'] = message;
    map['refresh'] = refresh;
    if (detail != null) {
      map['detail'] = detail?.map((v) => v.toJson()).toList();
    }
    map['details'] = details;
    map['status'] = status;
    return map;
  }

}
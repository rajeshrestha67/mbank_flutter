class NotificationViewDetails {
  NotificationViewDetails({
      this.coopDetailType, 
      this.title, 
      this.url,});

  NotificationViewDetails.fromJson(dynamic json) {
    coopDetailType = json['coopDetailType'];
    title = json['title'];
    url = json['url'];
  }
  String? coopDetailType;
  String? title;
  String? url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['coopDetailType'] = coopDetailType;
    map['title'] = title;
    map['url'] = url;
    return map;
  }

}
class NotificatioinInboxDetail {
  NotificatioinInboxDetail({
    this.date,
    this.title,
    this.body,
    this.topic,
    this.allCustomer,
    this.toMobile,
    this.allBankCustomer,
    this.allBranchCustomer,
    this.imageUrl,
  });

  NotificatioinInboxDetail.fromJson(dynamic json) {
    date = json['date'];
    title = json['title'];
    body = json['body'];
    topic = json['topic'];
    allCustomer = json['allCustomer'];
    toMobile = json['toMobile'];
    allBankCustomer = json['allBankCustomer'];
    allBranchCustomer = json['allBranchCustomer'];
    imageUrl = json['imageUrl'];
  }

  String? date;
  String? title;
  String? body;
  bool? topic;
  bool? allCustomer;
  bool? toMobile;
  bool? allBankCustomer;
  bool? allBranchCustomer;
  String? imageUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = date;
    map['title'] = title;
    map['body'] = body;
    map['topic'] = topic;
    map['allCustomer'] = allCustomer;
    map['toMobile'] = toMobile;
    map['allBankCustomer'] = allBankCustomer;
    map['allBranchCustomer'] = allBranchCustomer;
    map['imageUrl'] = imageUrl;
    return map;
  }
}

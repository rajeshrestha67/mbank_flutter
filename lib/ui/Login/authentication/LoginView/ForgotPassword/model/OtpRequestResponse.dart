// class OtpRequestResponse {
//   OtpRequestResponse({
//       this.responseStatus,
//       this.message,
//       this.refresh,
//       this.detail,
//       this.details,
//       this.status,});
//
//   OtpRequestResponse.fromJson(dynamic json) {
//     responseStatus = json['responseStatus'];
//     message = json['message'];
//     refresh = json['refresh'];
//     detail = json['detail'];
//     details = json['details'];
//     status = json['status'];
//   }
//   String? responseStatus;
//   String? message;
//   dynamic refresh;
//   dynamic detail;
//   dynamic details;
//   String? status;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['responseStatus'] = responseStatus;
//     map['message'] = message;
//     map['refresh'] = refresh;
//     map['detail'] = detail;
//     map['details'] = details;
//     map['status'] = status;
//     return map;
//   }
//
// }
// To parse this JSON data, do
//
//     final bannerResponse = bannerResponseFromJson(jsonString);

import 'dart:convert';

BannerResponse bannerResponseFromJson(String str) => BannerResponse.fromJson(json.decode(str));

String bannerResponseToJson(BannerResponse data) => json.encode(data.toJson());

class BannerResponse {
  BannerResponse({
    required this.status,
    required this.code,
    required this.message,
    required this.details,
    required this.detail,
  });

  String status;
  String code;
  String message;
  List<String?> details;
  List<Detail> detail;

  factory BannerResponse.fromJson(Map<String, dynamic> json) => BannerResponse(
    status: json["status"],
    code: json["code"],
    message: json["message"],
    details: List<String>.from(json["details"].map((x) => x)),
    detail: List<Detail>.from(json["detail"].map((x) => Detail.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "code": code,
    "message": message,
    "details": List<dynamic>.from(details.map((x) => x)),
    "detail": List<dynamic>.from(detail.map((x) => x.toJson())),
  };
}

class Detail {
  Detail({
    required this.id,
    required this.image,
    this.bankId,
    required this.status,
    required this.placement,
    required this.screenImageType,
    this.imageUrl,
  });

  int id;
  String image;
  int? bankId;
  String status;
  int placement;
  String screenImageType;
  String? imageUrl;

  factory Detail.fromJson(Map<String, dynamic> json) => Detail(
    id: json["id"],
    image: json["image"],
    bankId: json["bankId"],
    status: json["status"],
    placement: json["placement"],
    screenImageType: json["screenImageType"],
    imageUrl: json["imageUrl"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
    "bankId": bankId,
    "status": status,
    "placement": placement,
    "screenImageType": screenImageType,
    "imageUrl": imageUrl,
  };
}

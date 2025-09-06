// To parse this JSON data, do
//
//     final walletDetailsModel = walletDetailsModelFromJson(jsonString);

import 'dart:convert';

WalletDetailsModel walletDetailsModelFromJson(String str) => WalletDetailsModel.fromJson(json.decode(str));

String walletDetailsModelToJson(WalletDetailsModel data) => json.encode(data.toJson());

class WalletDetailsModel {
  String? message;
  Shops? shops;

  WalletDetailsModel({
    this.message,
    this.shops,
  });

  WalletDetailsModel copyWith({
    String? message,
    Shops? shops,
  }) =>
      WalletDetailsModel(
        message: message ?? this.message,
        shops: shops ?? this.shops,
      );

  factory WalletDetailsModel.fromJson(Map<String, dynamic> json) => WalletDetailsModel(
    message: json["message"],
    shops: json["shops"] == null ? null : Shops.fromJson(json["shops"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "shops": shops?.toJson(),
  };
}

class Shops {
  String? id;
  ShopId? shopId;
  String? userId;
  int? pointsEarned;
  int? v;

  Shops({
    this.id,
    this.shopId,
    this.userId,
    this.pointsEarned,
    this.v,
  });

  Shops copyWith({
    String? id,
    ShopId? shopId,
    String? userId,
    int? pointsEarned,
    int? v,
  }) =>
      Shops(
        id: id ?? this.id,
        shopId: shopId ?? this.shopId,
        userId: userId ?? this.userId,
        pointsEarned: pointsEarned ?? this.pointsEarned,
        v: v ?? this.v,
      );

  factory Shops.fromJson(Map<String, dynamic> json) => Shops(
    id: json["_id"],
    shopId: json["shopId"] == null ? null : ShopId.fromJson(json["shopId"]),
    userId: json["userId"],
    pointsEarned: json["points_earned"],
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "shopId": shopId?.toJson(),
    "userId": userId,
    "points_earned": pointsEarned,
    "__v": v,
  };
}

class ShopId {
  String? id;
  String? shopName;
  String? speciality;
  List<Timing>? timings;
  int? pointLimit;

  ShopId({
    this.id,
    this.shopName,
    this.speciality,
    this.timings,
    this.pointLimit,
  });

  ShopId copyWith({
    String? id,
    String? shopName,
    String? speciality,
    List<Timing>? timings,
    int? pointLimit,
  }) =>
      ShopId(
        id: id ?? this.id,
        shopName: shopName ?? this.shopName,
        speciality: speciality ?? this.speciality,
        timings: timings ?? this.timings,
        pointLimit: pointLimit ?? this.pointLimit,
      );

  factory ShopId.fromJson(Map<String, dynamic> json) => ShopId(
    id: json["_id"],
    shopName: json["shop_name"],
    speciality: json["speciality"],
    timings: json["timings"] == null ? [] : List<Timing>.from(json["timings"]!.map((x) => Timing.fromJson(x))),
    pointLimit: json["point_limit"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "shop_name": shopName,
    "speciality": speciality,
    "timings": timings == null ? [] : List<dynamic>.from(timings!.map((x) => x.toJson())),
    "point_limit": pointLimit,
  };
}

class Timing {
  String? day;
  String? open;
  String? close;
  String? id;

  Timing({
    this.day,
    this.open,
    this.close,
    this.id,
  });

  Timing copyWith({
    String? day,
    String? open,
    String? close,
    String? id,
  }) =>
      Timing(
        day: day ?? this.day,
        open: open ?? this.open,
        close: close ?? this.close,
        id: id ?? this.id,
      );

  factory Timing.fromJson(Map<String, dynamic> json) => Timing(
    day: json["day"],
    open: json["open"],
    close: json["close"],
    id: json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "day": day,
    "open": open,
    "close": close,
    "_id": id,
  };
}

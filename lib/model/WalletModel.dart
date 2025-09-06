// To parse this JSON data, do
//
//     final walletModel = walletModelFromJson(jsonString);

import 'dart:convert';

WalletModel walletModelFromJson(String str) => WalletModel.fromJson(json.decode(str));

String walletModelToJson(WalletModel data) => json.encode(data.toJson());

class WalletModel {
  String? message;
  List<Shop>? shops;

  WalletModel({
    this.message,
    this.shops,
  });

  WalletModel copyWith({
    String? message,
    List<Shop>? shops,
  }) =>
      WalletModel(
        message: message ?? this.message,
        shops: shops ?? this.shops,
      );

  factory WalletModel.fromJson(Map<String, dynamic> json) => WalletModel(
    message: json["message"],
    shops: json["shops"] == null ? [] : List<Shop>.from(json["shops"]!.map((x) => Shop.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "shops": shops == null ? [] : List<dynamic>.from(shops!.map((x) => x.toJson())),
  };
}

class Shop {
  String? id;
  ShopId? shopId;
  String? userId;
  int? pointsEarned;
  int? v;

  Shop({
    this.id,
    this.shopId,
    this.userId,
    this.pointsEarned,
    this.v,
  });

  Shop copyWith({
    String? id,
    ShopId? shopId,
    String? userId,
    int? pointsEarned,
    int? v,
  }) =>
      Shop(
        id: id ?? this.id,
        shopId: shopId ?? this.shopId,
        userId: userId ?? this.userId,
        pointsEarned: pointsEarned ?? this.pointsEarned,
        v: v ?? this.v,
      );

  factory Shop.fromJson(Map<String, dynamic> json) => Shop(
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
  int? pointLimit;

  ShopId({
    this.id,
    this.shopName,
    this.speciality,
    this.pointLimit,
  });

  ShopId copyWith({
    String? id,
    String? shopName,
    String? speciality,
    int? pointLimit,
  }) =>
      ShopId(
        id: id ?? this.id,
        shopName: shopName ?? this.shopName,
        speciality: speciality ?? this.speciality,
        pointLimit: pointLimit ?? this.pointLimit,
      );

  factory ShopId.fromJson(Map<String, dynamic> json) => ShopId(
    id: json["_id"],
    shopName: json["shop_name"],
    speciality: json["speciality"],
    pointLimit: json["point_limit"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "shop_name": shopName,
    "speciality": speciality,
    "point_limit": pointLimit,
  };
}

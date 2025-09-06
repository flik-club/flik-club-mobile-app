import 'dart:convert';

class MarketShopsModel {
  List<Datum>? data;
  int? currentPage;
  dynamic nextPage;
  String? message;

  MarketShopsModel({
    this.data,
    this.currentPage,
    this.nextPage,
    this.message,
  });

  factory MarketShopsModel.fromJson(Map<String, dynamic> json) => MarketShopsModel(
    data: json["data"] == null
        ? []
        : List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    currentPage: json["currentPage"],
    nextPage: json["nextPage"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "currentPage": currentPage,
    "nextPage": nextPage,
    "message": message,
  };
}

class Datum {
  String? id;
  String? shopName;
  String? description;
  String? speciality;
  String? category;
  String? tagId;
  int? pointLimit;
  String? userId;
  String? address;
  double? lat;
  double? long;
  List<Timing>? timings;

  Datum({
    this.id,
    this.shopName,
    this.description,
    this.speciality,
    this.category,
    this.tagId,
    this.pointLimit,
    this.userId,
    this.address,
    this.lat,
    this.long,
    this.timings,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["_id"],
    shopName: json["shop_name"],
    description: json["description"],
    speciality: json["speciality"],
    category: json["category"],
    tagId: json["tagId"],
    pointLimit: json["point_limit"],
    userId: json["userId"],
    address: json["address"],
    lat: json["lat"]?.toDouble(),
    long: json["long"]?.toDouble(),
    timings: json["timings"] == null
        ? []
        : List<Timing>.from(json["timings"].map((x) => Timing.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "shop_name": shopName,
    "description": description,
    "speciality": speciality,
    "category": category,
    "tagId": tagId,
    "point_limit": pointLimit,
    "userId": userId,
    "address": address,
    "lat": lat,
    "long": long,
    "timings": timings == null ? [] : List<dynamic>.from(timings!.map((x) => x.toJson())),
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

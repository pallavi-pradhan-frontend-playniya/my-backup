

import 'dart:convert';

Gamehomescreen gamehomescreenFromJson(String str) => Gamehomescreen.fromJson(json.decode(str));

String gamehomescreenToJson(Gamehomescreen data) => json.encode(data.toJson());

class Gamehomescreen {
  bool success;
  String message;
  Data data;

  Gamehomescreen({
    required this.success,
    required this.message,
    required this.data,
  });

  factory Gamehomescreen.fromJson(Map<String, dynamic> json) => Gamehomescreen(
    success: json["success"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
  };
}

class Data {
  List<AllGame> allGames;
  List<Category> categories;
  List<Corousel> corousels;
  List<TodaySpecial> todaySpecials;
  List<Tournament> tournaments;
  List<HomeSection> homeSections;

  Data({
    required this.allGames,
    required this.categories,
    required this.corousels,
    required this.todaySpecials,
    required this.tournaments,
    required this.homeSections,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    allGames: List<AllGame>.from(json["allGames"].map((x) => AllGame.fromJson(x))),
    categories: List<Category>.from(json["categories"].map((x) => Category.fromJson(x))),
    corousels: List<Corousel>.from(json["corousels"].map((x) => Corousel.fromJson(x))),
    todaySpecials: List<TodaySpecial>.from(json["todaySpecials"].map((x) => TodaySpecial.fromJson(x))),
    tournaments: List<Tournament>.from(json["Tournaments"].map((x) => Tournament.fromJson(x))),
    homeSections: List<HomeSection>.from(json["homeSections"].map((x) => HomeSection.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "allGames": List<dynamic>.from(allGames.map((x) => x.toJson())),
    "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
    "corousels": List<dynamic>.from(corousels.map((x) => x.toJson())),
    "todaySpecials": List<dynamic>.from(todaySpecials.map((x) => x.toJson())),
    "Tournaments": List<dynamic>.from(tournaments.map((x) => x.toJson())),
    "homeSections": List<dynamic>.from(homeSections.map((x) => x.toJson())),
  };
}

class AllGame {
  String id;
  String name;
  List<String> category;
  String bgImage;
  int? v;

  AllGame({
    required this.id,
    required this.name,
    required this.category,
    required this.bgImage,
    this.v,
  });

  factory AllGame.fromJson(Map<String, dynamic> json) => AllGame(
    id: json["_id"],
    name: json["name"],
    category: List<String>.from(json["category"].map((x) => x)),
    bgImage: json["bgImage"],
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "category": List<dynamic>.from(category.map((x) => x)),
    "bgImage": bgImage,
    "__v": v,
  };
}

class Category {
  String id;
  String name;

  Category({
    required this.id,
    required this.name,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["_id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
  };
}

class Corousel {
  String id;
  String title;
  String description;
  String bgImage;
  int v;
  String? buttonTitle;
  String? buttonUrl;

  Corousel({
    required this.id,
    required this.title,
    required this.description,
    required this.bgImage,
    required this.v,
    this.buttonTitle,
    this.buttonUrl,
  });

  factory Corousel.fromJson(Map<String, dynamic> json) => Corousel(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    bgImage: json["bgImage"],
    v: json["__v"],
    buttonTitle: json["buttonTitle"],
    buttonUrl: json["buttonUrl"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "bgImage": bgImage,
    "__v": v,
    "buttonTitle": buttonTitle,
    "buttonUrl": buttonUrl,
  };
}

class HomeSection {
  int order;
  String title;
  List<String> games;

  HomeSection({
    required this.order,
    required this.title,
    required this.games,
  });

  factory HomeSection.fromJson(Map<String, dynamic> json) => HomeSection(
    order: json["order"],
    title: json["title"],
    games: List<String>.from(json["games"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "order": order,
    "title": title,
    "games": List<dynamic>.from(games.map((x) => x)),
  };
}

class TodaySpecial {
  String id;
  String title;
  String description;
  String bgImage;
  int v;

  TodaySpecial({
    required this.id,
    required this.title,
    required this.description,
    required this.bgImage,
    required this.v,
  });

  factory TodaySpecial.fromJson(Map<String, dynamic> json) => TodaySpecial(
    id: json["_id"],
    title: json["title"],
    description: json["description"],
    bgImage: json["bgImage"],
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "description": description,
    "bgImage": bgImage,
    "__v": v,
  };
}

class Tournament {
  String id;
  String title;
  int ppr;
  int firstPrize;
  int secondPrize;
  int thirdPrize;
  int allowedCount;
  int currentCount;
  int entryFee;
  bool isDeleted;
  String status;
  String type;
  Consolations consolations;
  AllGame gameId;
  String bgImage;
  DateTime startTime;
  DateTime endTime;
  DateTime createdAt;
  DateTime updatedAt;
  int v;
  List<String> participants;
  AllGame game;

  Tournament({
    required this.id,
    required this.title,
    required this.ppr,
    required this.firstPrize,
    required this.secondPrize,
    required this.thirdPrize,
    required this.allowedCount,
    required this.currentCount,
    required this.entryFee,
    required this.isDeleted,
    required this.status,
    required this.type,
    required this.consolations,
    required this.gameId,
    required this.bgImage,
    required this.startTime,
    required this.endTime,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    required this.participants,
    required this.game,
  });

  factory Tournament.fromJson(Map<String, dynamic> json) => Tournament(
    id: json["_id"],
    title: json["title"],
    ppr: json["PPR"],
    firstPrize: json["firstPrize"],
    secondPrize: json["secondPrize"],
    thirdPrize: json["thirdPrize"],
    allowedCount: json["allowedCount"],
    currentCount: json["currentCount"],
    entryFee: json["entryFee"],
    isDeleted: json["isDeleted"],
    status: json["status"],
    type: json["type"],
    consolations: Consolations.fromJson(json["consolations"]),
    gameId: AllGame.fromJson(json["gameId"]),
    bgImage: json["bgImage"],
    startTime: DateTime.parse(json["startTime"]),
    endTime: DateTime.parse(json["endTime"]),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    v: json["__v"],
    participants: List<String>.from(json["participants"].map((x) => x)),
    game: AllGame.fromJson(json["game"]),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "PPR": ppr,
    "firstPrize": firstPrize,
    "secondPrize": secondPrize,
    "thirdPrize": thirdPrize,
    "allowedCount": allowedCount,
    "currentCount": currentCount,
    "entryFee": entryFee,
    "isDeleted": isDeleted,
    "status": status,
    "type": type,
    "consolations": consolations.toJson(),
    "gameId": gameId.toJson(),
    "bgImage": bgImage,
    "startTime": startTime.toIso8601String(),
    "endTime": endTime.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
    "participants": List<dynamic>.from(participants.map((x) => x)),
    "game": game.toJson(),
  };
}

class Consolations {
  Consolations();

  factory Consolations.fromJson(Map<String, dynamic> json) => Consolations(
  );

  Map<String, dynamic> toJson() => {
  };
}

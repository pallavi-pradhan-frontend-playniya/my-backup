// To parse this JSON data, do
//
//     final matchOptions = matchOptionsFromJson(jsonString);

import 'dart:convert';

MatchOptions matchOptionsFromJson(String str) => MatchOptions.fromJson(json.decode(str));

String matchOptionsToJson(MatchOptions data) => json.encode(data.toJson());

class MatchOptions {
  bool success;
  List<ListElement> list;

  MatchOptions({
    required this.success,
    required this.list,
  });

  factory MatchOptions.fromJson(Map<String, dynamic> json) => MatchOptions(
    success: json["success"],
    list: List<ListElement>.from(json["list"].map((x) => ListElement.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "list": List<dynamic>.from(list.map((x) => x.toJson())),
  };
}

class ListElement {
  String id;
  int numberOfPlayers;
  int minimumPlayers;
  int winningAmount;
  int bettingAmount;
  String type;
  String gameId;
  int v;
  int activeRoomCount;

  ListElement({
    required this.id,
    required this.numberOfPlayers,
    required this.minimumPlayers,
    required this.winningAmount,
    required this.bettingAmount,
    required this.type,
    required this.gameId,
    required this.v,
    required this.activeRoomCount,
  });

  factory ListElement.fromJson(Map<String, dynamic> json) => ListElement(
    id: json["_id"],
    numberOfPlayers: json["numberOfPlayers"],
    minimumPlayers: json["minimumPlayers"],
    winningAmount: json["winningAmount"],
    bettingAmount: json["bettingAmount"],
    type: json["type"],
    gameId: json["gameId"],
    v: json["__v"],
    activeRoomCount: json["activeRoomCount"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "numberOfPlayers": numberOfPlayers,
    "minimumPlayers": minimumPlayers,
    "winningAmount": winningAmount,
    "bettingAmount": bettingAmount,
    "type": type,
    "gameId": gameId,
    "__v": v,
    "activeRoomCount": activeRoomCount,
  };
}

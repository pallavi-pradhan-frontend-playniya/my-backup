// To parse this JSON data, do
//
//     final walletModels = walletModelsFromJson(jsonString);

import 'dart:convert';

WalletModels walletModelsFromJson(String str) => WalletModels.fromJson(json.decode(str));

String walletModelsToJson(WalletModels data) => json.encode(data.toJson());

class WalletModels {
  int statusCode;
  bool success;
  String message;
  Data data;

  WalletModels({
    required this.statusCode,
    required this.success,
    required this.message,
    required this.data,
  });

  factory WalletModels.fromJson(Map<String, dynamic> json) => WalletModels(
    statusCode: json["statusCode"],
    success: json["success"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "success": success,
    "message": message,
    "data": data.toJson(),
  };
}

class Data {
  int depositedAmount;
  double bonusAmount;
  int withdrawAmount;
  double initialbonusAmount;

  Data({
    required this.depositedAmount,
    required this.bonusAmount,
    required this.withdrawAmount,
    required this.initialbonusAmount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    depositedAmount: json["depositedAmount"],
    bonusAmount: json["bonusAmount"]?.toDouble(),
    withdrawAmount: json["withdrawAmount"],
    initialbonusAmount: json["initialbonusAmount"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "depositedAmount": depositedAmount,
    "bonusAmount": bonusAmount,
    "withdrawAmount": withdrawAmount,
    "initialbonusAmount": initialbonusAmount,
  };
}

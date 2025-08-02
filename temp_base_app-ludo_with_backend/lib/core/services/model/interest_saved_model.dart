import 'dart:convert';

Interestssaved interestssavedFromJson(String str) => Interestssaved.fromJson(json.decode(str));
String interestssavedToJson(Interestssaved data) => json.encode(data.toJson());

class Interestssaved {
  bool success;
  String message;
  User user;

  Interestssaved({
    required this.success,
    required this.message,
    required this.user,
  });

  factory Interestssaved.fromJson(Map<String, dynamic> json) => Interestssaved(
    success: json["success"],
    message: json["message"],
    user: User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "user": user.toJson(),
  };
}

class User {
  String id;
  String phone;
  String uniqueId;
  String name;
  String email;
  String role;
  bool underReview;
  bool isBlocked;
  int coins;
  String referralCode;
  int walletBalance;
  dynamic referredBy;
  bool isEmailVerified;
  bool isPhoneVerified;
  bool isAadharVerified;
  bool isPanVerified;
  bool isTruecallerVerified;
  String aadharNumber;
  List<String> interests;
  int v;

  User({
    required this.id,
    required this.phone,
    required this.uniqueId,
    required this.name,
    required this.email,
    required this.role,
    required this.underReview,
    required this.isBlocked,
    required this.coins,
    required this.referralCode,
    required this.walletBalance,
    required this.referredBy,
    required this.isEmailVerified,
    required this.isPhoneVerified,
    required this.isAadharVerified,
    required this.isPanVerified,
    required this.isTruecallerVerified,
    required this.aadharNumber,
    required this.interests,
    required this.v,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["_id"],
    phone: json["phone"],
    uniqueId: json["uniqueId"],
    name: json["name"],
    email: json["email"],
    role: json["role"],
    underReview: json["underReview"],
    isBlocked: json["isBlocked"],
    coins: json["coins"],
    referralCode: json["referralCode"],
    walletBalance: json["walletBalance"],
    referredBy: json["referredBy"],
    isEmailVerified: json["isEmailVerified"],
    isPhoneVerified: json["isPhoneVerified"],
    isAadharVerified: json["isAadharVerified"],
    isPanVerified: json["isPanVerified"],
    isTruecallerVerified: json["isTruecallerVerified"],
    aadharNumber: json["aadharNumber"],
    interests: List<String>.from(json["interests"].map((x) => x)),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "phone": phone,
    "uniqueId": uniqueId,
    "name": name,
    "email": email,
    "role": role,
    "underReview": underReview,
    "isBlocked": isBlocked,
    "coins": coins,
    "referralCode": referralCode,
    "walletBalance": walletBalance,
    "referredBy": referredBy,
    "isEmailVerified": isEmailVerified,
    "isPhoneVerified": isPhoneVerified,
    "isAadharVerified": isAadharVerified,
    "isPanVerified": isPanVerified,
    "isTruecallerVerified": isTruecallerVerified,
    "aadharNumber": aadharNumber,
    "interests": List<dynamic>.from(interests.map((x) => x)),
    "__v": v,
  };
}

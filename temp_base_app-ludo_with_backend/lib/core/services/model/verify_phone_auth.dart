// verify_phone_auth.dart (New Model Structure)
import 'dart:convert';

VerifyPhoneAuth verifyPhoneAuthFromJson(String str) => VerifyPhoneAuth.fromJson(json.decode(str));

String verifyPhoneAuthToJson(VerifyPhoneAuth data) => json.encode(data.toJson());

class VerifyPhoneAuth {
  bool success;
  String message;
  Data data;

  VerifyPhoneAuth({
    required this.success,
    required this.message,
    required this.data,
  });

  factory VerifyPhoneAuth.fromJson(Map<String, dynamic> json) => VerifyPhoneAuth(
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
  String accessToken;
  String refreshToken;
  User user;

  Data({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    accessToken: json["accessToken"],
    refreshToken: json["refreshToken"],
    user: User.fromJson(json["user"]),
  );

  Map<String, dynamic> toJson() => {
    "accessToken": accessToken,
    "refreshToken": refreshToken,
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
  String aadharNumber;
  List<String> interests;
  String panNumber;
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
    required this.aadharNumber,
    required this.interests,
    required this.panNumber,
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
    aadharNumber: json["aadharNumber"],
    interests: List<String>.from(json["interests"].map((x) => x)),
    panNumber: json["panNumber"],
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
    "aadharNumber": aadharNumber,
    "interests": List<dynamic>.from(interests.map((x) => x)),
    "panNumber": panNumber,
    "__v": v,
  };
}

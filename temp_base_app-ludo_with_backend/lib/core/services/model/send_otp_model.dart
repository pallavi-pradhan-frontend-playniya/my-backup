
// send_otp_model.dart
import 'dart:convert';

SendOtp sendOtpFromJson(String str) => SendOtp.fromJson(json.decode(str));

String sendOtpToJson(SendOtp data) => json.encode(data.toJson());

class SendOtp {
  bool success;
  String message;
  Data data;

  SendOtp({
    required this.success,
    required this.message,
    required this.data,
  });

  factory SendOtp.fromJson(Map<String, dynamic> json) => SendOtp(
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
  bool userRegistered;

  Data({
    required this.userRegistered,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    userRegistered: json["userRegistered"],
  );

  Map<String, dynamic> toJson() => {
    "userRegistered": userRegistered,
  };
}
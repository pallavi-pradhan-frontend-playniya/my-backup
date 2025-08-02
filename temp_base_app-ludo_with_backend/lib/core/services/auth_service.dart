
// login_repository.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import 'model/send_otp_model.dart';

class LoginRepository {
  Future<SendOtp> sendOtp(String phone) async {
    final url = Uri.parse(ApiConstants.sendOtp);

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'phone': phone}),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return sendOtpFromJson(response.body);
      } else {
        throw Exception('Failed to send OTP: ${response.statusCode} ${response.reasonPhrase}');
      }
    } catch (e) {
      throw Exception('Network error during OTP sending: $e');
    }
  }
}

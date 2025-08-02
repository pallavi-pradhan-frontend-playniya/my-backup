// otp_verification_service.dart
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import 'model/verify_phone_auth.dart';

class OtpVerificationService {
  /// 🔸 random guest‑name generator →  playerxyz123, playerxyz342 ...
  static String _generateGuestName() {
    final random = Random();
    final num = random.nextInt(900) + 100; // 100‑999
    return 'playerxyz$num';
  }

  static Future<bool> verifyOtpAndStore({
    required BuildContext context,
    required String phone,
    required String code,
    required String deviceId,
    String? referral,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bool userRegistered = prefs.getBool('userRegistered') ?? false;

      final uri = Uri.parse(ApiConstants.verifyOtp);

      final Map<String, dynamic> payload = {
        "phone": phone,
        "code": code,
        "deviceId": deviceId,
        "fcmToken": "demo_fcm_token",
        "userRegistered": userRegistered,
      };

      if (referral != null && referral.isNotEmpty) {
        payload["referral"] = referral;
      }

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final result = VerifyPhoneAuth.fromJson(responseData);
        final user = result.data.user; // Updated to access through data

        /* ---------- 🔸 NAME FALLBACK LOGIC ---------- */
        final safeName = (user.name.trim().isNotEmpty)
            ? user.name
            : _generateGuestName(); // null/empty ⇒ guest name
        /* ------------------------------------------- */

        // Store all user data using the new structure
        await prefs.setBool('success', result.success);
        await prefs.setString('accessToken', result.data.accessToken);
        await prefs.setString('refreshToken', result.data.refreshToken);
        await prefs.setString('message', result.message);
        await prefs.setString('panNumber', user.panNumber);
        await prefs.setString('id', user.id);
        await prefs.setString('phone', user.phone);
        await prefs.setString('uniqueId', user.uniqueId);
        await prefs.setString('name', safeName);            // ✅ updated line
        await prefs.setString('email', user.email);
        await prefs.setString('role', user.role);
        await prefs.setBool('underReview', user.underReview);
        await prefs.setBool('isBlocked', user.isBlocked);
        await prefs.setInt('coins', user.coins);
        await prefs.setString('referralCode', user.referralCode);
        await prefs.setInt('walletBalance', user.walletBalance);
        await prefs.setString('referredBy', user.referredBy?.toString() ?? '');
        await prefs.setBool('isEmailVerified', user.isEmailVerified);
        await prefs.setBool('isPhoneVerified', user.isPhoneVerified);
        await prefs.setBool('isAadharVerified', user.isAadharVerified);
        await prefs.setBool('isPanVerified', user.isPanVerified);
        await prefs.setString('aadharNumber', user.aadharNumber);
        await prefs.setStringList('interests', user.interests);
        await prefs.setInt('v', user.v);

        // Additional
        await prefs.setString('deviceId', deviceId);
        await prefs.setString('fcmToken', 'demo_fcm_token');
        await prefs.setBool('userRegistered', user.isPhoneVerified);

        if (referral != null && referral.isNotEmpty) {
          await prefs.setString('referral', referral);
        }

        return true;
      } else {
        debugPrint('OTP Verification Failed: ${response.body}');
        return false;
      }
    } catch (e) {
      debugPrint('Error verifying OTP: $e');
      return false;
    }
  }
}

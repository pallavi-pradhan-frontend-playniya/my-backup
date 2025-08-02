import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/constants/api_constants.dart';
import 'models/game_home_screen_model.dart';

/// Exception to indicate authentication is required
class AuthRequiredException implements Exception {
  final String message;

  AuthRequiredException([this.message = "Authentication Required"]);

  @override
  String toString() => message;
}

class HomeDataService {
  Future<Gamehomescreen> fetchHomeData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('accessToken');

      if (token == null) {
        debugPrint('No access token found. User might not be logged in.');
        throw AuthRequiredException('Access token not found. User may not be logged in.');
      }

      final response = await http.get(
        Uri.parse(ApiConstants.getHomeData),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = gamehomescreenFromJson(response.body);

        // Optionally cache it locally
        await prefs.setString('homeDataJson', response.body);

        return data;
      } else if (response.statusCode == 401) {
        debugPrint('Unauthorized access: ${response.body}');
        throw AuthRequiredException('Session expired or unauthorized. Please log in again.');
      } else {
        debugPrint("Failed to load home data: ${response.statusCode} ${response.body}");
        throw Exception("Failed to load home data: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Exception while fetching home data: $e");
      rethrow; // Propagate error to UI layer
    }
  }
}

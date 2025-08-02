
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/api_constants.dart';
import '../../../data/service/models/game_home_screen_model.dart';
import 'model/tournament_registration_model.dart';

class TournamentApiService {
  static Future<TournamentRegistrationResponse> registerForTournament({
    required Tournament tournament,
    String? uniqueId,
    bool useBonus = true,
  }) async {
    try {
      // ------------------------------------------------------------------
      // 1. Resolve uniqueId
      // ------------------------------------------------------------------

      String? id = uniqueId;
      if (id == null || id.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        id = prefs.getString('uniqueId');
      }
      if (id == null || id.isEmpty) {
        throw Exception('Unique ID not found in SharedPreferences');
      }

      // ------------------------------------------------------------------
      // 2. Build minimal request body
      // ------------------------------------------------------------------

      final requestBody = jsonEncode({
        'uniqueId': id,
        'tournamentId': tournament.id,
        'useBonus': useBonus,
      });

      // ------------------------------------------------------------------
      // 3. Log details (debug mode)
      // ------------------------------------------------------------------

      debugPrint('=== TOURNAMENT REGISTRATION REQUEST ===');
      debugPrint('URL: ${ApiConstants.registerTournament}');
      debugPrint('Body: $requestBody');
      debugPrint('=======================================');

      // ------------------------------------------------------------------
      // 4. Send POST request
      // ------------------------------------------------------------------

      final response = await http.post(
        Uri.parse(ApiConstants.registerTournament),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: requestBody,
      );
      // ------------------------------------------------------------------
      // 5. Debug response
      // ------------------------------------------------------------------

      debugPrint('=== TOURNAMENT REGISTRATION RESPONSE ===');
      debugPrint('Status: ${response.statusCode}');
      debugPrint('Body: ${response.body}');
      debugPrint('Headers: ${response.headers}');
      debugPrint('========================================');

      // ------------------------------------------------------------------
      // 6. Handle response
      // ------------------------------------------------------------------

      if (response.statusCode == 200 || response.statusCode == 201) {
        return tournamentRegistrationResponseFromJson(response.body);
      }

      // Error branch
      final errorBody = jsonDecode(response.body);
      final errorMessage = errorBody['message'] ?? 'Registration failed';
      throw Exception(errorMessage);
    } on http.ClientException {
      throw Exception('Network error: Unable to connect to server');
    } catch (e) {
      debugPrint('❌ Tournament registration error: $e');
      rethrow;
    }
  }

  // ------------------------------------------------------------------
  // Helper methods (same )
  // ------------------------------------------------------------------

  /// Returns `true` if user can still register for [tournament].
  static bool canRegisterForTournament(Tournament tournament) =>
      tournament.status.toLowerCase() == 'announced' &&
      tournament.currentCount < tournament.allowedCount;
  /// Human‑readable status for buttons etc.
  static String getRegistrationStatusMessage(Tournament tournament) {
    if (tournament.currentCount >= tournament.allowedCount) {
      return '🔒 Tournament Full';
    }
    if (tournament.status.toLowerCase() == 'announced') {
      return '🚀 Join Tournament';
    }
    return '📋 Tournament ${tournament.status}';
  }
  /// Checks quickly if we already have a `uniqueId`.
  static Future<bool> hasUniqueId() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString('uniqueId');
    return id != null && id.isNotEmpty;
  }

  /// Returns stored `uniqueId`, or `null`.
  static Future<String?> getUniqueId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('uniqueId');
  }
}

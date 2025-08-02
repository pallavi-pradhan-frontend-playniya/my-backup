// File: lib/models/tournament_registration_model.dart

import 'dart:convert';

class TournamentRegistrationRequest {
  final String uniqueId;
  final Map<String, dynamic> tournament;
  final bool useBonus;

  TournamentRegistrationRequest({
    required this.uniqueId,
    required this.tournament,
    required this.useBonus,
  });

  Map<String, dynamic> toJson() => {
    "uniqueId": uniqueId,
    "tournament": tournament,
    "useBonus": useBonus,
  };
}

class TournamentRegistrationResponse {
  final String message;

  TournamentRegistrationResponse({
    required this.message,
  });

  factory TournamentRegistrationResponse.fromJson(Map<String, dynamic> json) =>
      TournamentRegistrationResponse(
        message: json["message"] ?? "",
      );

  Map<String, dynamic> toJson() => {
    "message": message,
  };
}

// Helper functions for JSON parsing
TournamentRegistrationResponse tournamentRegistrationResponseFromJson(String str) =>
    TournamentRegistrationResponse.fromJson(json.decode(str));

String tournamentRegistrationResponseToJson(TournamentRegistrationResponse data) =>
    json.encode(data.toJson());

String tournamentRegistrationRequestToJson(TournamentRegistrationRequest data) =>
    json.encode(data.toJson());
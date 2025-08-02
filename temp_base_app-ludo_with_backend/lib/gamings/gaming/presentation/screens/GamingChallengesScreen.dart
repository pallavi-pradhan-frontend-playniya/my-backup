import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/services/model/interest_saved_model.dart';
import '../../../../../core/theme/background_image_effect.dart';
import '../../../../../routes/route_names.dart';
import '../bloc/interest_selection_cubit.dart';
import '../widgets/common_button.dart';
import '../widgets/game_selection_grid.dart';

class GamingChallengesScreen extends StatelessWidget {
  GamingChallengesScreen({Key? key}) : super(key: key);

  final List<String> gameKeys = [
    'arcade',
    'puzzle',
    'trivia',
    'board_games',
    'quiz',
    'racing',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => InterestSelectionCubit(),
      child: Scaffold(
        body: Stack(
          children: [
            const BackgroundImageEffect(),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 50),
                      Text(
                        'choose_game'.tr(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'up_to'.tr(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      GameSelectionGrid(),
                      const SizedBox(height: 40),
                      BlocBuilder<InterestSelectionCubit, Set<int>>(
                        builder: (context, selectedGames) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
                            child: CommonButton(
                              text: 'continue'.tr(),
                              onPressed: () => submitSelectedGames(context),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> submitSelectedGames(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('accessToken');
    if (accessToken == null) {
      print("Access token not found.");
      return;
    }

    final selectedIndices = context.read<InterestSelectionCubit>().state;
       if (selectedIndices.isEmpty) {
         ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('please_select_at_least_one_game'.tr())),
         );
         return;
      }
    final List<String> selectedInterests = selectedIndices
        .map((index) => gameKeys[index])
        .toSet()
        .toList();

    final url = Uri.parse( ApiConstants.saveInterests);
    try {
    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({"interests": selectedInterests}),
    );

         if (response.statusCode == 200) {
           Navigator.pushReplacementNamed(context, RouteNames.homepage);
           final result = interestssavedFromJson(response.body);
           debugPrint("Success: ${result.message}");
           ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text('interests_saved_successfully'.tr())),
           );
        } else {
           debugPrint("Failed: ${response.statusCode} - ${response.body}");
           ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('failed_to_save_interests'.tr())),
           );
         }
       }
       catch (e) {
         debugPrint("Network error: $e");
        //  ScaffoldMessenger.of(context).showSnackBar(
        //    // SnackBar(content: Text('network_error'.tr())),
        // );
       }
  }
}

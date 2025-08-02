import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../rank_screens/card.dart';
import '../../tik_tak _toe/presentation/result_screen/green_button.dart';
import '../../tik_tak _toe/presentation/result_screen/winner/common_button.dart';
import '../../tik_tak _toe/presentation/result_screen/winner/common_widgets.dart';
// import 'package:shared_preferences/shared_preferences.dart';

class FirstScreen extends StatefulWidget {
  final Map<String, dynamic>? gameData;
  final String? playerSessionId;

  const FirstScreen({super.key, this.gameData, this.playerSessionId});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  String winnerName = 'You';
  String winAmount = '0';
  bool isCurrentPlayerWinner = false;
  List<Map<String, dynamic>> leaderboardData = [];
  final bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    print("🔴 game data: ${widget.gameData}");
    print("🔴 player id: ${widget.playerSessionId}");

    _createLeaderboardData(widget.gameData!, widget.playerSessionId!);
  }

  bool _isCurrentPlayer(String playerId) {
    return widget.playerSessionId != null && playerId == widget.playerSessionId;
  }

  void _createLeaderboardData(
    Map<String, dynamic> gameData,
    String currentPlayerId,
  ) {
    final Map<String, dynamic> playersData = gameData['players'] ?? {};
    final String winnerId = gameData['winner'] ?? '';
    final dynamic finalWinAmount = gameData['winAmount'] ?? 0;

    List<Map<String, dynamic>> players = [];

    playersData.forEach((playerId, playerData) {
      final bool isCurrent = playerId == currentPlayerId;
      final bool isWinner = playerId == winnerId;

      players.add({
        'id': playerId,
        'name': isCurrent ? 'You' : (playerData['name'] ?? 'Player'),
        'score': playerData['score'] ?? 0,
        'isWinner': isWinner,
        'isCurrentPlayer': isCurrent,
        'winAmount': isWinner ? finalWinAmount : null,
      });
    });

    // Sort players by score descending
    players.sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));

    // Assign rank
    for (int i = 0; i < players.length; i++) {
      players[i]['rank'] = i + 1;
    }

    leaderboardData = players;
    isCurrentPlayerWinner = winnerId == currentPlayerId;
    setState(() {});
    print("===============================");
    print(leaderboardData);
    print("===============================");
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child:
            _isLoading
                ? const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                )
                : SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: screenHeight),
                    child: Column(
                      children: [
                        // Back Button Row
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.04,
                            vertical: screenHeight * 0.01,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap:
                                    () => Navigator.of(
                                      context,
                                    ).popUntil((route) => route.isFirst),
                                child: const Icon(
                                  Icons.arrow_back_ios,
                                  color: AppColors.whiteColor,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            children: [
                              // Win / Lose Display
                              if (isCurrentPlayerWinner) ...[
                                ResultTextTitle(
                                  text: 'YOU',
                                  isWin: true,
                                  fontSize: 90,
                                ),
                                ResultTextTitle(
                                  text: 'WIN!',
                                  isWin: true,
                                  fontSize: 90,
                                ),
                              ] else ...[
                                ResultTextTitle(
                                  text: 'YOU',
                                  isWin: false,
                                  fontSize: 90,
                                ),
                                ResultTextTitle(
                                  text: 'LOSE!',
                                  isWin: false,
                                  fontSize: 90,
                                ),
                              ],
                              SizedBox(height: screenHeight * 0.05),

                              // Leaderboard Cards
                              if (leaderboardData.isEmpty)
                                const Text(
                                  'No leaderboard data available',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                )
                              else
                                ...leaderboardData.map((player) {
                                  if (player['rank'] == 1) {
                                    return AnimatedLeaderboardCard(
                                      rank: player['rank'],
                                      playerName: player['name'],
                                      score: player['score'].toString(),
                                      // winAmount: player['winAmount'],
                                      winAmount:
                                          player['winAmount']?.toString(),
                                      imagePath: 'assets/match_making/j.png',
                                      isWinner: player['isWinner'],
                                      isMainPlayer: player['isCurrentPlayer'],
                                      animationDelay: 200,
                                    );
                                  } else {
                                    return CustomLeaderboardCard(
                                      rank: player['rank'],
                                      playerName: player['name'],
                                      score: player['score'].toString(),
                                      profileImage: 'assets/match_making/j.png',
                                      isMainPlayer: player['isCurrentPlayer'],
                                      isHighlighted: player['isCurrentPlayer'],
                                    );
                                  }
                                }).toList(),
                            ],
                          ),
                        ),

                        // Play Again Buttons
                        Column(
                          children: [
                            GradientButton(
                              text: 'Play with ₹500 to win ₹1000',
                              icon: Icons.emoji_events,
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFAC01), Color(0xFFFFD44F)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              onPressed: () {
                                // Add play again with 500 logic here
                              },
                            ),
                            const SizedBox(height: 10),
                            CommonGreenButton(
                              text: 'PLAY NEW GAME',
                              onTap: () {
                                Navigator.of(
                                  context,
                                ).popUntil((route) => route.isFirst);
                              },
                              backgroundColor: AppColors.buttonColor,
                              textColor: AppColors.whiteColor,
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
      ),
    );
  }
}

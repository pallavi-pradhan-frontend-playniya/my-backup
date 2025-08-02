
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// These imports assume they exist in your project structure
import '../../../../../../../core/theme/app_colors.dart';
import 'card.dart';
import '../tik_tak _toe/presentation/result_screen/green_button.dart';
import '../tik_tak _toe/presentation/result_screen/winner/common_button.dart';
import '../tik_tak _toe/presentation/result_screen/winner/common_widgets.dart';

class FirstScreen extends StatefulWidget {
  final Map<String, dynamic>? gameData;
  final List? normalizedPlayers;
  final String? playerSessionId;

  const FirstScreen({
    super.key,
    this.gameData,
    this.normalizedPlayers,
    this.playerSessionId,
  });

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  // These are not needed anymore as they are derived inside the build process
  // String winnerName = 'You';
  // String winAmount = '0';
  // bool isCurrentPlayerWinner = false;

  List<Map<String, dynamic>> leaderboardData = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAndProcessGameData();
  }

  Future<void> _loadAndProcessGameData() async {
    // Small delay to ensure smooth transition
    await Future.delayed(const Duration(milliseconds: 200));

    Map<String, dynamic>? dataToProcess;
    // Prioritize fresh data from the widget
    if (widget.gameData != null) {
      dataToProcess = widget.gameData;
    } else {
      // Fallback to stored data
      final prefs = await SharedPreferences.getInstance();
      final storedJson = prefs.getString('game_result_data');
      if (storedJson != null) {
        try {
          dataToProcess = jsonDecode(storedJson) as Map<String, dynamic>;
        } catch (e) {
          print("Error decoding stored JSON data: $e");
        }
      }
    }

    if (dataToProcess != null) {
      _processAndBuildLeaderboard(dataToProcess);
    } else {
      print("⚠️ No game data found to process.");
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // +++ NEW: A robust function to process different data formats
  void _processAndBuildLeaderboard(Map<String, dynamic> gameData) {
    try {
      final winnerId = gameData['winner'] as String?;
      // +++ MODIFIED: Handle 'winningAmount' from new format, fallback to old keys
      final String finalWinAmount = (gameData['winningAmount'] ?? gameData['winAmount'] ?? '0').toString();

      if (winnerId == null) {
        print("❌ Error: 'winner' ID is missing in game data.");
        return;
      }

      List<Map<String, dynamic>> rawPlayersList = [];

      // +++ NEW: Handle the new "scores" array format
      if (gameData['scores'] != null && gameData['scores'] is List) {
        rawPlayersList = List<Map<String, dynamic>>.from(gameData['scores']);
        // +++ NEW: Handle the old "players" map format
      } else if (gameData['players'] != null && gameData['players'] is Map) {
        final playersMap = gameData['players'] as Map<String, dynamic>;
        playersMap.forEach((playerId, playerData) {
          rawPlayersList.add({
            'playerId': playerId, // Keep original key for consistency
            'name': playerData['name'] ?? 'Player',
            'score': playerData['score'] ?? 0,
          });
        });
      } else {
        print("❌ Error: No player data ('scores' or 'players') found.");
        return;
      }

      // Now, build the final leaderboard data from the normalized list
      _createLeaderboardData(rawPlayersList, winnerId, finalWinAmount);

    } catch (e) {
      print('❌ Error processing game data: $e');
      // Set an empty state to avoid crashing the UI
      setState(() {
        leaderboardData = [];
      });
    }
  }

  bool _isCurrentPlayer(String playerId) {
    return widget.playerSessionId != null && playerId == widget.playerSessionId;
  }

  // +++ MODIFIED: This function now works with a list of players
  void _createLeaderboardData(List<Map<String, dynamic>> playersList, String winnerId, String finalWinAmount) {
    List<Map<String, dynamic>> processedPlayers = [];

    // Step 1: Collect and process player data
    for (var player in playersList) {
      final playerId = player['playerId'] as String; // The key from the server
      final isCurrent = _isCurrentPlayer(playerId);
      final isWinner = playerId == winnerId;

      processedPlayers.add({
        'id': playerId,
        'name': isCurrent ? 'You' : (player['name'] ?? 'Player'),
        'score': player['score'] ?? 0,
        'isWinner': isWinner,
        'isCurrentPlayer': isCurrent,
        'winAmount': isWinner ? finalWinAmount : null, // Assign win amount only to the winner
      });
    }

    // Step 2: Sort players by score in descending order
    processedPlayers.sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));

    // Step 3: Assign rank and status
    List<Map<String, dynamic>> finalLeaderboard = [];
    for (int i = 0; i < processedPlayers.length; i++) {
      var player = processedPlayers[i];
      String status;
      // The player with the highest score is the winner
      if (player['isWinner']) {
        status = 'WIN!';
      } else if (i == processedPlayers.length - 1 && processedPlayers.length > 1) {
        status = 'LOSE!'; // Lowest score
      } else {
        status = '${i + 1}${_getOrdinalSuffix(i + 1)}'; // e.g., 2nd, 3rd
      }
      player['rank'] = i + 1;
      player['status'] = status;
      finalLeaderboard.add(player);
    }

    // Step 4: Update the state with the final leaderboard
    setState(() {
      leaderboardData = finalLeaderboard;
    });

    print("===============================");
    print("Final Leaderboard Data:");
    print(leaderboardData);
    print("===============================");
  }

  // Helper function to get ordinal suffix (e.g., 1st, 2nd, 3rd, 4th)
  String _getOrdinalSuffix(int rank) {
    if (rank % 10 == 1 && rank % 100 != 11) return 'st';
    if (rank % 10 == 2 && rank % 100 != 12) return 'nd';
    if (rank % 10 == 3 && rank % 100 != 13) return 'rd';
    return 'th';
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // +++ NEW: Find the current player's data from the processed leaderboard
    final currentPlayer = leaderboardData.isNotEmpty
        ? leaderboardData.firstWhere((p) => p['isCurrentPlayer'], orElse: () => {})
        : {};
    final bool isWinner = currentPlayer['status'] == 'WIN!';

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: Colors.white))
            : SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.04,
                  vertical: screenHeight * 0.01,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
                      child: const Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.whiteColor,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // +++ MODIFIED: Display status for the current player dynamically
                    if (currentPlayer.isNotEmpty)
                      Column(
                        children: [
                          ResultTextTitle(
                            text: currentPlayer['name'],
                            isWin: isWinner,
                            fontSize: 90,
                          ),
                          ResultTextTitle(
                            text: currentPlayer['status'],
                            isWin: isWinner,
                            fontSize: 90,
                          ),
                        ],
                      ),
                    SizedBox(height: screenHeight * 0.05),

                    // +++ MODIFIED: Render leaderboard from state
                    ...leaderboardData.map((player) {
                      Widget playerCard;
                      if (player['isWinner']) { // Use the 'isWinner' flag
                        playerCard = AnimatedLeaderboardCard(
                          rank: player['rank'],
                          playerName: player['name'],
                          score: player['score'].toString(),
                          winAmount: player['winAmount'], // This will now have the correct value
                          imagePath: 'assets/match_macking/j.png',
                          isWinner: true,
                          isMainPlayer: player['isCurrentPlayer'],
                          animationDelay: 200,
                        );
                      } else {
                        playerCard = CustomLeaderboardCard(
                          rank: player['rank'],
                          playerName: player['name'],
                          score: player['score'].toString(),
                          profileImage: 'assets/match_macking/j.png',
                          isMainPlayer: player['isCurrentPlayer'],
                          isHighlighted: player['isCurrentPlayer'],
                          winAmount: null, // Losers don't have a win amount
                        );
                      }
                      return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: playerCard
                      );
                    }).toList(),
                  ],
                ),
              ),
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
                    onPressed: () {},
                  ),
                  const SizedBox(height: 10),
                  CommonGreenButton(
                    text: 'PLAY NEW GAME',
                    onTap: () {},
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
    );
  }
}
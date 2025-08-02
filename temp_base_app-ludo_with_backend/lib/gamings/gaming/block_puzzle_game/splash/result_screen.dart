// // lib/gamings/rank_screens/firstScreens.dart

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:playniya/features/gaming/block_puzzle_game/splash/card.dart';
// import 'package:playniya/features/gaming/fig_tik_tak%20_toe/presentation/result_screen/green_button.dart';
// import 'package:playniya/features/gaming/fig_tik_tak%20_toe/presentation/result_screen/winner/common_button.dart';
// import 'package:playniya/features/gaming/fig_tik_tak%20_toe/presentation/result_screen/winner/common_widgets.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../../../../../../core/theme/app_colors.dart';

// class FirstScreen extends StatefulWidget {
//   // final List? normalizedPlayers;
//   final Map<String, dynamic>? gameData;
//   final String? playerSessionId;
//   final int? winAmount;
//   final int? betAmount;

//   const FirstScreen({
//     super.key,
//     required this.gameData,
//     // this.normalizedPlayers,
//     this.betAmount,
//     required this.playerSessionId,
//     required this.winAmount,
//   });

//   @override
//   State<FirstScreen> createState() => _FirstScreenState();
// }

// class _FirstScreenState extends State<FirstScreen> {
//   String winnerName = 'You';
//   String winAmount = '0';
//   bool isCurrentPlayerWinner = false;
//   List<Map<String, dynamic>> leaderboardData = [];
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadGameData();
//   }

//   // Future<void> _loadGameData() async {
//   //   // A small delay can help UI transitions feel smoother
//   //   await Future.delayed(const Duration(milliseconds: 200));

//   //   Map<String, dynamic>? dataToProcess;
//   //   if (widget.gameData != null) {
//   //     dataToProcess = widget.gameData;
//   //   } else {
//   //     final prefs = await SharedPreferences.getInstance();
//   //     final storedJson = prefs.getString('game_result_data');
//   //     if (storedJson != null) {
//   //       try {
//   //         dataToProcess = jsonDecode(storedJson) as Map<String, dynamic>;
//   //       } catch (e) {
//   //         print("Error decoding stored JSON data: $e");
//   //       }
//   //     }
//   //   }

//   //   if (dataToProcess != null) {
//   //     _processGameData(dataToProcess);
//   //   } else {
//   //     print("⚠️ No game data found to process.");
//   //   }

//   //   if (mounted) {
//   //     setState(() {
//   //       _isLoading = false;
//   //     });
//   //   }
//   // }

//   // **** THIS IS THE CORRECTED LOGIC ****
//   // void _processGameData(Map<String, dynamic> gameData) {
//   //   try {
//   //     final winnerId = gameData['winner'] as String?;
//   //     final playersData = gameData['players'] as Map<String, dynamic>?;

//   //     if (winnerId != null && playersData != null) {
//   //       final winnerInfo = playersData[winnerId];

//   //       if (winnerInfo != null) {
//   //         // 1. Reliably find the final win amount from multiple possible locations.
//   //         final String finalWinAmount =
//   //             gameData['winAmount']?.toString() ??
//   //             winnerInfo['winAmount']?.toString() ??
//   //             '0';

//   //         // 2. Update state variables used by the UI.
//   //         setState(() {
//   //           isCurrentPlayerWinner = _isCurrentPlayer(winnerId);
//   //           winnerName =
//   //               isCurrentPlayerWinner
//   //                   ? 'You'
//   //                   : (winnerInfo['name'] ?? 'Player');
//   //           winAmount = finalWinAmount;

//   //           print("✅ Winner: $winnerName | Win Amount: $winAmount");

//   //           // 3. Pass the found amount to the leaderboard builder.
//   //           _createLeaderboardData(playersData, winnerId, finalWinAmount);
//   //         });
//   //       }
//   //     }
//   //   } catch (e) {
//   //     print('❌ Error processing game data: $e');
//   //   }
//   // }

//   // !  calling leaderboard
//   // _createLeaderboardData(playersData, winnerId, finalWinAmount);

//   bool _isCurrentPlayer(String playerId) {
//     return widget.playerSessionId != null && playerId == widget.playerSessionId;
//   }

//   // **** THIS FUNCTION IS NOW MORE RELIABLE ****
//   void _createLeaderboardData(
//     Map<String, dynamic> playersData,
//     String winnerId,
//     String finalWinAmount,
//   ) {
//     List<Map<String, dynamic>> players = [];

//     playersData.forEach((playerId, playerData) {
//       final isCurrent = _isCurrentPlayer(playerId);
//       final isWinner = playerId == winnerId;

//       players.add({
//         'id': playerId,
//         'name': isCurrent ? 'You' : (playerData['name'] ?? 'Player'),
//         'score': playerData['score'] ?? 0,
//         'isWinner': isWinner,
//         'isCurrentPlayer': isCurrent,
//         // 4. Assign the win amount ONLY to the winner's data map.
//         'winAmount': isWinner ? finalWinAmount : null,
//       });
//     });

//     // Sort players by score in descending order.
//     players.sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));

//     // Assign rank to each player.
//     for (int i = 0; i < players.length; i++) {
//       players[i]['rank'] = i + 1;
//     }

//     // Update the final leaderboard data.
//     leaderboardData = players;
//     print("===============================");
//     print(leaderboardData);
//     print("===============================");
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       body: SafeArea(
//         child:
//             _isLoading
//                 ? const Center(
//                   child: CircularProgressIndicator(color: Colors.white),
//                 )
//                 : SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: screenWidth * 0.04,
//                           vertical: screenHeight * 0.01,
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             GestureDetector(
//                               onTap:
//                                   () => Navigator.of(
//                                     context,
//                                   ).popUntil((route) => route.isFirst),
//                               child: const Icon(
//                                 Icons.arrow_back_ios,
//                                 color: AppColors.whiteColor,
//                                 size: 24,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.02),
//                       Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: Column(
//                           children: [
//                             if (isCurrentPlayerWinner) ...[
//                               ResultTextTitle(
//                                 text: 'YOU',
//                                 isWin: true,
//                                 fontSize: 90,
//                               ),
//                               ResultTextTitle(
//                                 text: 'WIN!',
//                                 isWin: true,
//                                 fontSize: 90,
//                               ),
//                             ] else ...[
//                               ResultTextTitle(
//                                 text: 'YOU',
//                                 isWin: false,
//                                 fontSize: 90,
//                               ),
//                               ResultTextTitle(
//                                 text: 'LOSE!',
//                                 isWin: false,
//                                 fontSize: 90,
//                               ),
//                             ],
//                             SizedBox(height: screenHeight * 0.05),

//                             // The UI will now render correctly because leaderboardData is populated correctly
//                             ...leaderboardData.map((player) {
//                               Widget playerCard;
//                               if (player['rank'] == 1) {
//                                 playerCard = AnimatedLeaderboardCard(
//                                   rank: player['rank'],
//                                   playerName: player['name'],
//                                   score: player['score'].toString(),
//                                   winAmount:
//                                       player['winAmount'], // This will now have the correct value
//                                   imagePath: 'assets/match_macking/j.png',
//                                   isWinner: player['isWinner'],
//                                   isMainPlayer: player['isCurrentPlayer'],
//                                   animationDelay: 200,
//                                 );
//                               } else {
//                                 playerCard = CustomLeaderboardCard(
//                                   rank: player['rank'],
//                                   playerName: player['name'],
//                                   score: player['score'].toString(),
//                                   profileImage: 'assets/match_macking/j.png',
//                                   isMainPlayer: player['isCurrentPlayer'],
//                                   isHighlighted: player['isCurrentPlayer'],
//                                   // winAmount:
//                                   //     null, // Non-winners don't show an amount
//                                   // animationDelay: 800 + ((player['rank'] - 2) * 400),
//                                 );
//                               }
//                               return playerCard;
//                             }).toList(),
//                           ],
//                         ),
//                       ),
//                       Column(
//                         children: [
//                           GradientButton(
//                             text: 'Play with ₹500 to win ₹1000',
//                             icon: Icons.emoji_events,
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFFFFAC01), Color(0xFFFFD44F)],
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                             ),
//                             onPressed: () {},
//                           ),
//                           const SizedBox(height: 10),
//                           CommonGreenButton(
//                             text: 'PLAY NEW GAME',
//                             onTap: () {},
//                             backgroundColor: AppColors.buttonColor,
//                             textColor: AppColors.whiteColor,
//                           ),
//                           const SizedBox(height: 20),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//       ),
//     );
//   }
// }

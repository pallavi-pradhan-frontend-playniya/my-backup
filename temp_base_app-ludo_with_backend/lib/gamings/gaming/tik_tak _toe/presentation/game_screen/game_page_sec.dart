import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../data/service/tik_tak_toe_web_socket_service.dart';
import '../splash/tik_tak _toe_grid.dart';
import 'game_widget.dart';
import 'dart:async';


class TikGameScreen extends StatefulWidget {
  final WebSocketService webSocketService;
  final String mySessionId;
  const TikGameScreen({super.key, required this.webSocketService, required this.mySessionId});
  @override
  State<TikGameScreen> createState() => _TikGameScreenState();
}

class _TikGameScreenState extends State<TikGameScreen> {
  List<String> board = List.filled(9, '');
  bool isPlayerXTurn = true;
  bool isMyTurn = false;
  int playerXScore = 250;
  int playerOScore = 150;
  String gameStatus = '';
  int timeLeft = 98;

  List boardStatus = [];

  StreamSubscription? _webSocketSubscription;

  // 👇 Added move tracking
  List<int> xMoves = [];
  List<int> oMoves = [];
  void initState() {
    super.initState();
    _listenToGameUpdates();
  }

  void makeMove(int index) {
    if (!isMyTurn) return;

    if(isMyTurn){
      widget.webSocketService.sendMessage({"type":"move","data":{"position":index}});
    } else{
    print("Currently Not My Turn");

    }

    // setState(() {
    //   String currentSymbol = isPlayerXTurn ? 'X' : 'O';
    //   List<int> currentMoves = isPlayerXTurn ? xMoves : oMoves;
    //
    //   // Don't allow tapping opponent's box
    //   if (board[index] != '' && board[index] != currentSymbol) return;
    //
    //   // Remove oldest move if already 3 moves made
    //   if (currentMoves.length == 3) {
    //     int oldIndex = currentMoves.removeAt(0);
    //     board[oldIndex] = ''; // make old cell empty again
    //   }
    //
    //   // Add the new move
    //   currentMoves.add(index);
    //   board[index] = currentSymbol;
    //
    //   // Check for winner
    //   checkWinner(currentSymbol, currentMoves);
    //
    //   // If no winner yet, switch turn
    //   if (gameStatus == '') {
    //     isPlayerXTurn = !isPlayerXTurn;
    //   }
    // });
  }


  void updateBoard(var data) {

    if (gameStatus != '') return;

    var boardData = data["board"];

    for (int i = 0; i < 9; i++){

    setState(() {

      if(boardData[i] == 0){
        board[i] = '';
        return;
      }
      else if(boardData[i] == 1){
        board[i] = 'X';
        return;
      }
      else if(boardData[i] == 2){
        board[i] = 'O';
        return;
      }


      if (gameStatus == '') {
        isPlayerXTurn = !isPlayerXTurn;
      }
    });
    }
  }


  void _listenToGameUpdates() {
    _webSocketSubscription = widget.webSocketService.messages.listen((message) {
      if (true) {
        print("Listening At Game Page Sec: $message");
      }

      if (message is Map<String, dynamic>) {
        // Handle different message types
        print(message['type']);
        switch (message['type']) {

          case 'countdown':
          // Handle server-sent countdown
            print(message['data']);
            break;


          case 'state':
            if(boardStatus != message["data"]["board"]){
              boardStatus = message["data"]["board"];
              print("=== CURRENT STATE JSON DATA ===");
              updateBoard(message["data"]);
              // print(boardStatus);

              print("==============================");

            }

            setState(() {
              message["data"]["players"].forEach((key, value) {
                if(key == widget.mySessionId){
                  playerXScore = value["timeRemaining"];
                }else{
                  playerOScore = value["timeRemaining"];
                }

              });

            });

            isMyTurn = (message["data"]["currentTurn"] == widget.mySessionId);

            // print(message['data']);

          case 'current_state':
            final data = message['data'];
            if (data != null) {
              print("=== CURRENT STATE JSON DATA ===");
              print("==============================");

            }
            break;


        }
      }
    });
  }

  void checkWinner(String symbol, List<int> playerMoves) {
    List<List<int>> winningCombinations = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8],
      [0, 3, 6], [1, 4, 7], [2, 5, 8],
      [0, 4, 8], [2, 4, 6]
    ];

    for (List<int> combo in winningCombinations) {
      if (combo.every((pos) => playerMoves.contains(pos))) {
        gameStatus = '$symbol Wins!';
        if (symbol == 'X') {
          playerXScore += 10;
        } else {
          playerOScore += 10;
        }
        return;
      }
    }

    // ❌ No draw logic — game continues until win
  }

  void resetGame() {
    setState(() {
      board = List.filled(9, '');
      isPlayerXTurn = true;
      gameStatus = '';
      timeLeft = 98;
      xMoves.clear();
      oMoves.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/Images/tik_tak_background.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Score Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.account_circle, color: AppColors.buttonColor),
                                  const SizedBox(width: 5),
                                  Text("YOUR SCORE: ",
                                      style: GoogleFonts.slackey(
                                          color: AppColors.whiteColor,
                                          fontWeight: FontWeight.bold)),
                                  Text("$playerXScore",
                                      style: GoogleFonts.slackey(
                                          color: AppColors.buttonColor,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  const Icon(Icons.account_circle, color: AppColors.red),
                                  const SizedBox(width: 5),
                                  Text("PLAYERXD123: ",
                                      style: GoogleFonts.slackey(
                                          color: AppColors.whiteColor,
                                          fontWeight: FontWeight.bold)),
                                  Text("$playerOScore",
                                      style: GoogleFonts.slackey(
                                          color: AppColors.red,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: const [
                              Icon(Icons.volume_off, color: AppColors.whiteColor),
                              SizedBox(width: 8),
                              Icon(Icons.settings, color: AppColors.whiteColor),
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Timer
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text("Time Left : ",
                              style: GoogleFonts.slackey(
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18)),
                          Text("$timeLeft",
                              style: GoogleFonts.slackey(
                                  color: AppColors.red,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Game Status
                      if (gameStatus.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            gameStatus,
                            style: const TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      const Spacer(),

                      // Game Board - Fixed Size
                      Center(
                        child: Container(
                          width: 300,
                          height: 300,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF01242A),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.buttonColor, width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.buttonColor.withOpacity(0.3),
                                spreadRadius: 15,
                                blurRadius: 15,
                              ),
                            ],
                          ),
                          child: CustomPaint(
                            painter: BoardPainter(),
                            child: GridView.builder(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 1.0,
                                crossAxisSpacing: 4,
                                mainAxisSpacing: 4,
                              ),
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 9,
                              itemBuilder: (context, index) {
                                return GameCell(
                                  symbol: board[index],
                                  onTap: () => makeMove(index),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),

                      // Reset Button
                      if (gameStatus.isNotEmpty)
                        ElevatedButton(
                          onPressed: resetGame,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.buttonColor,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          ),
                          child: const Text(
                            'Play Again',
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

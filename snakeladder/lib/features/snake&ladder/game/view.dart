import 'dart:math' as math;
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:snakeladder/features/snake&ladder/game/wig.dart';
import '../../../core/theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Snakes and Ladders',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // --- GAME STATE VARIABLES ---
  late PlayerData _player;

  int _diceValue = 1;
  String _gameMessage = "";
  bool _isGameRunning = true;
  bool _isTurnInProgress = false;
  bool _isDiceRolling = false;
  final GlobalKey _boardKey = GlobalKey();

  // --- GAME DATA ---
  final Map<int, Map<String, dynamic>> _snakesData = {
    96: {
      'end': 65,
      'image': 'assets/Images/yellowgreensnake.svg',
      'type': 'right',
    },
    94: {'end': 53, 'image': 'assets/Images/redsnake1.svg', 'type': 'right'},
    81: {'end': 63, 'image': 'assets/Images/pinksnake.svg', 'type': 'right'},
    70: {'end': 49, 'image': 'assets/Images/snakepink2.svg', 'type': 'right'},
    66: {'end': 47, 'image': 'assets/Images/tealsnake.svg', 'type': 'left'},
    57: {
      'end': 17,
      'image': 'assets/Images/reaccentsnake.svg',
      'type': 'right',
    },
    43: {
      'end': 22,
      'image': 'assets/Images/yellorangesnake.svg',
      'type': 'right',
    },

    11: {'end': 9, 'image': 'assets/Images/tealsnake.svg', 'type': 'right'},

    36: {'end': 14, 'image': 'assets/Images/greensnake.svg', 'type': 'right'},
  };


  final Map<int, Map<String, dynamic>> _laddersData = {

    69: {'end': 92, 'image': 'assets/Images/ladder2.svg', 'type': 'straight'},

    45: {
      'end': 95,
      'image': 'assets/Images/ladderrightmove.svg',
      'type': 'left',
    },

    48: {
      'end': 67,
      'image': 'assets/Images/ladderleftmove.svg',
      'type': 'left',
    },

    42: {
      'end': 80,
      'image': 'assets/Images/ladderleftmove.svg',
      'type': 'left',
    },

    28: {
      'end': 47,
      'image': 'assets/Images/ladderleftmove.svg',
      'type': 'left',
    },

    2: {
      'end': 23,
      'image': 'assets/Images/ladderleftmove.svg',
      'type': 'right',
    },

    4: {
      'end': 26,
      'image': 'assets/Images/ladderleftmove.svg',
      'type': 'straight',
    },

    8: {
      'end': 50,
      'image': 'assets/Images/ladderleftmove.svg',
      'type': 'right',
    },
  };

  late final Map<int, int> _snakesLogic;
  late final Map<int, int> _laddersLogic;

  @override
  void initState() {
    super.initState();
    _snakesLogic = {
      for (var e in _snakesData.entries) e.key: e.value['end'] as int,
    };
    _laddersLogic = {
      for (var e in _laddersData.entries) e.key: e.value['end'] as int,
    };
    _resetGame();
  }

  void _resetGame() {
    setState(() {
      _player = PlayerData(
        name: 'Yash',
        pawnPositions: [0],
        score: 0,
        uniqueId: 'p1',
        playerColor: Colors.cyan,
        pawnAsset: 'assets/Images/bluecoin.svg',
        disqualified: false,
        movesTaken: 0,
        missedMoves: 0,
        sessionId: 'abc',
      );
      _diceValue = 1;
      _gameMessage = "Game Start! Tap the dice to roll.";
      _isGameRunning = true;
      _isTurnInProgress = false;
      _isDiceRolling = false;
    });
  }

  // --- GAME LOGIC METHODS ---
  Future<void> _rollDice() async {
    if (!_isGameRunning || _isTurnInProgress) return;
    setState(() {
      _isTurnInProgress = true;
      _isDiceRolling = true;
      _gameMessage = "Rolling...";
    });
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _diceValue = Random().nextInt(6) + 1;
      _isDiceRolling = false;
      _gameMessage = "You rolled a $_diceValue!";
    });
    await Future.delayed(const Duration(milliseconds: 500));
    await _movePawn();
  }

  Future<void> _movePawn() async {
    int currentPosition = _player.pawnPositions[0];
    if (currentPosition == 0) {
      await Future.delayed(const Duration(milliseconds: 300));
      setState(() {
        _player.pawnPositions[0] = _diceValue;
        _gameMessage =
            _diceValue == 6
                ? "You started with a 6! Roll again."
                : "You started! You are at square $_diceValue.";
        if (_diceValue != 6) _isTurnInProgress = false;
      });
      return;
    }

    int startPosition = currentPosition;
    for (int i = 0; i < _diceValue; i++) {
      if (startPosition + i + 1 > 100) break;
      setState(() => _player.pawnPositions[0]++);
      await Future.delayed(const Duration(milliseconds: 250));
    }

    int finalPosition = _player.pawnPositions[0];
    if (_snakesLogic.containsKey(finalPosition)) {
      await _animateSnakeReversePath(
        finalPosition,
        _snakesLogic[finalPosition]!,
      );
    } else if (_laddersLogic.containsKey(finalPosition)) {
      setState(() {
        _gameMessage = "Yay! A ladder!";
        _player.score += 10;
      });
      await Future.delayed(const Duration(milliseconds: 400));
      setState(() => _player.pawnPositions[0] = _laddersLogic[finalPosition]!);
      await Future.delayed(const Duration(milliseconds: 300));
    }

    if (_player.pawnPositions[0] == 100) {
      _handleWin();
      return;
    }

    if (_diceValue == 6) {
      setState(() {
        _gameMessage = "You rolled a 6, roll again!";
        _isTurnInProgress = false;
      });
    } else {
      await Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted)
          setState(() {
            _gameMessage = "Your turn. Tap the dice!";
            _isTurnInProgress = false;
          });
      });
    }
  }

  Future<void> _animateSnakeReversePath(int start, int end) async {
    setState(() => _gameMessage = "Oh no! A snake!");
    await Future.delayed(const Duration(milliseconds: 400));
    for (int i = start; i >= end; i--) {
      setState(() => _player.pawnPositions[0] = i);
      await Future.delayed(const Duration(milliseconds: 30));
    }
  }

  void _handleWin() {
    setState(() {
      _isGameRunning = false;
      _gameMessage = "Congratulations, you won!";
    });
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (ctx) => AlertDialog(
            title: const Text("Game Over!"),
            content: const Text("You are the winner!"),
            actions: [
              TextButton(
                child: const Text("Play Again"),
                onPressed: () {
                  Navigator.of(ctx).pop();
                  _resetGame();
                },
              ),
            ],
          ),
    );
  }

  // --- UI HELPER METHODS ---
  Offset _getPixelOffsetForPawn(int number, double boardSize) {
    if (number <= 0) return const Offset(-100, -100);
    double squareSize = (boardSize - 30) / 10;
    int boardRowFromBottom = (number - 1) ~/ 10;
    int visualRowFromTop = 9 - boardRowFromBottom;
    int col =
        (boardRowFromBottom % 2 == 0)
            ? (number - 1) % 10
            : 9 - ((number - 1) % 10);
    double pawnSize = 25.0;
    double dx = 15 + (col * squareSize) + (squareSize / 2) - (pawnSize / 2);
    double dy =
        15 +
        (visualRowFromTop * squareSize) +
        (squareSize / 2) -
        (pawnSize / 2);
    return Offset(dx, dy);
  }

  Rect _getSquareRect(int number, double boardSize) {
    if (number <= 0 || number > 100) return Rect.zero;
    double squareSize = (boardSize - 30) / 10;
    int boardRowFromBottom = (number - 1) ~/ 10;
    int visualRowFromTop = 9 - boardRowFromBottom;
    int col =
        (boardRowFromBottom % 2 == 0)
            ? (number - 1) % 10
            : 9 - ((number - 1) % 10);
    double left = 15 + (col * squareSize);
    double top = 15 + (visualRowFromTop * squareSize);
    return Rect.fromLTWH(left, top, squareSize, squareSize);
  }

  Widget _buildSnakeOrLadder(
    int startSquare,
    int endSquare,
    String imagePath,
    String type,
    bool isSnake,
  ) {
    final double boardSize = MediaQuery.of(context).size.width - 16;
    final startRect = _getSquareRect(startSquare, boardSize);
    final endRect = _getSquareRect(endSquare, boardSize);
    final double padding = isSnake ? 2 : 12;

    final left = math.min(startRect.left, endRect.left) + padding;
    final top = math.min(startRect.top, endRect.top) + padding;
    final right = math.max(startRect.right, endRect.right) - padding;
    final bottom = math.max(startRect.bottom, endRect.bottom) - padding;
    final width = right - left;
    final height = bottom - top;

    if (width <= 0 || height <= 0) return const SizedBox.shrink();

    Widget imageWidget = SvgPicture.asset(imagePath, fit: BoxFit.fill);

    // यह साँप और सीढ़ी दोनों के लिए काम करेगा यदि 'type' 'left' है।
    if (type == 'left') {
      imageWidget = Transform.flip(flipX: true, child: imageWidget);
    }

    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: imageWidget,
    );
  }

  // --- BUILD METHOD ---
  @override
  Widget build(BuildContext context) {
    final double boardSize = MediaQuery.of(context).size.width - 16;
    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: SvgPicture.asset(
                'assets/Images/snakeladderbackground.svg',
                fit: BoxFit.cover,
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 60),
                      _buildGameBoard(boardSize),
                      const SizedBox(height: 80),
                      _buildControlPanel(),
                      const SizedBox(height: 20),
                      Center(child: PlayerInfoCard(player: _player)),
                      const SizedBox(height: 20),
                      _buildGameMessage(),
                    ],
                  ),
                ),
              ),
            ),
            _buildTopIcons(),
          ],
        ),
      ),
    );
  }

  // --- BUILDER WIDGETS ---
  Widget _buildGameBoard(double boardSize) {
    return Stack(
      key: _boardKey,
      clipBehavior: Clip.none,
      children: [
        const GameBoardWidget(),
        ..._laddersData.entries
            .map(
              (entry) => _buildSnakeOrLadder(
                entry.key,
                entry.value['end'],
                entry.value['image'],
                entry.value['type'],
                false,
              ),
            )
            .toList(),
        ..._snakesData.entries
            .map(
              (entry) => _buildSnakeOrLadder(
                entry.key,
                entry.value['end'],
                entry.value['image'],
                entry.value['type'],
                true,
              ),
            )
            .toList(),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 200),
          curve: Curves.linear,
          top: _getPixelOffsetForPawn(_player.pawnPositions[0], boardSize).dy,
          left: _getPixelOffsetForPawn(_player.pawnPositions[0], boardSize).dx,
          child: SvgPicture.asset(_player.pawnAsset, width: 25, height: 25),
        ),
      ],
    );
  }

  Widget _buildControlPanel() {
    return Row(
      children: [
        _buildDecorativeDice(),
        const SizedBox(width: 10),
        _buildDecorativeDice(),
        const SizedBox(width: 30),
        GestureDetector(
          onTap: _rollDice,
          child: Opacity(
            opacity: _isTurnInProgress ? 0.6 : 1.0,
            child: Container(
              width: 85,
              height: 85,
              child:
                  _isDiceRolling
                      ? Image.asset(
                        'assets/animation/dice_roll.gif',
                        fit: BoxFit.contain,
                      )
                      : Padding(
                        padding: const EdgeInsets.all(7.5),
                        child: Image.asset(
                          'assets/animation/dice_$_diceValue.png',
                          fit: BoxFit.contain,
                        ),
                      ),
            ),
          ),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.only(bottom: 40.0),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.message_outlined,
              size: 50,
              color: AppColors.whiteColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGameMessage() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        _gameMessage,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Positioned _buildTopIcons() {
    return Positioned(
      top: 10,
      right: 20,
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.volume_off,
              size: 35,
              color: AppColors.whiteColor,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.settings_sharp,
              color: AppColors.whiteColor,
              size: 35,
            ),
          ),
        ],
      ),
    );
  }

  Container _buildDecorativeDice() {
    return Container(
      width: 65,
      height: 65,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xFFCB9359),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.asset('assets/animation/dice_1.png', fit: BoxFit.contain),
    );
  }
}

// --- DATA CLASS ---
class PlayerData {
  List<int> pawnPositions;
  int score;
  int movesTaken;
  int missedMoves;
  bool disqualified;
  final String sessionId;
  final String name;
  final String uniqueId;
  final Color playerColor;
  final String pawnAsset;

  PlayerData({
    required this.pawnPositions,
    required this.score,
    required this.movesTaken,
    required this.missedMoves,
    required this.disqualified,
    required this.sessionId,
    required this.name,
    required this.uniqueId,
    required this.playerColor,
    required this.pawnAsset,
  });
}

// --- CONSTANTS CLASS ---
class AppColors {
  static const Color whiteColor = Colors.white;
}

// --- PLAYER INFO CARD WIDGET ---
class PlayerInfoCard extends StatelessWidget {
  final PlayerData player;
  const PlayerInfoCard({Key? key, required this.player}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 25),
          height: 78,
          width: 92,

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        Stack(
          children: [
            Container(
              height: 60,
              width: 95,
              decoration: BoxDecoration(
                border: Border.all(width: 3, color: player.playerColor),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 1.27, color: Colors.white),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFCB9359), Color(0xFF7A4E1D)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
            ),
            Positioned(
              bottom: 5,
              left: 13,
              right: 13,
              top: 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 25,
                        width: 25,
                        child: SvgPicture.asset(
                          'assets/Images/player1.svg',
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.favorite, size: 10, color: Colors.red),
                          Icon(Icons.favorite, size: 10, color: Colors.red),
                          Icon(Icons.favorite, size: 10, color: Colors.red),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Score',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.89,
                          fontFamily: 'Changa One',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        '${player.score}',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: player.playerColor,
                          fontSize: 16.96,
                          fontFamily: 'Changa One',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          bottom: -3,
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              player.name,
              style: const TextStyle(
                fontFamily: 'Changa One',
                fontWeight: FontWeight.w400,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }
}


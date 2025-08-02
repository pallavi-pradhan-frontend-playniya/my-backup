
import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For vibration
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';
import 'dart:async';
import '../data/service/ludo_web_socket_service.dart';
import 'package:audioplayers/audioplayers.dart';
// Assuming FirstScreen is in this path. Adjust if necessary.
import '../rank_screens/firstScreens.dart';

// -- Data Models for Cleaner State Management --

enum PlayerColor { red, green, blue, yellow }

class Pawn {
  final String id; // e.g., "blue_0", "red_2"
  final PlayerColor color;
  final List<Offset> path;
  final Offset homeOffset; // Position inside the home square
  int currentIndex; // 0 is home, 1 is the start, 57 is the goal.
  Offset currentGridOffset; // The (x, y) position on the 15x15 grid

  Pawn({
    required this.id,
    required this.color,
    required this.path,
    required this.homeOffset,
    this.currentIndex = 0,
  }) : currentGridOffset = path[0]; // Start at the beginning of the path (home)
}

// -- The Main Widget --

class FullLudoBoard extends StatefulWidget {
  final WebSocketService webSocketService;
  final List normalizedPlayers;
  // +++ ADDED: We need to know the session ID of the person using the app.
  final String currentPlayerSessionId;

  const FullLudoBoard({
    super.key,
    required this.webSocketService,
    required this.normalizedPlayers,
    // +++ ADDED: Required in constructor
    required this.currentPlayerSessionId,
  });

  @override
  State<FullLudoBoard> createState() => _FullLudoBoardState();
}

class _FullLudoBoardState extends State<FullLudoBoard>
    with TickerProviderStateMixin {
  // Scores
  var blueScore = 'BLUE';
  var redScore = 'RED';
  var greenScore = 'GREEN';
  var yellowScore = 'YELLOW';

  StreamSubscription? _webSocketSubscription;
  List<Pawn> pawns = [];
  Map<String, List> previousPawnData = {}; // To track changes

  // Settings variables
  bool gameMusic = false;
  bool gameSound = false;
  bool messageSound = false;
  bool vibrations = true;

  // HINT: Sound player instance add किया गया है
  final AudioPlayer _audioPlayer = AudioPlayer();

  // HINT 1: यहाँ active player track करने के लिए variable add किया गया है
  String? activePlayerSessionId; // Current active player's session ID

  // HINT: Safe spots (star positions) define किए गए हैं sound के लिए
  static final List<Offset> safeSpots = [
    Offset(6, 2),   // Green safe spot
    Offset(8, 12),  // Blue safe spot
    Offset(2, 8),   // Red safe spot
    Offset(12, 6),  // Yellow safe spot
  ];

  // HINT: Home positions define किए गए हैं sound के लिए
  static final Map<PlayerColor, Offset> homePositions = {
    PlayerColor.red: Offset(1, 6),
    PlayerColor.green: Offset(8, 1),
    PlayerColor.blue: Offset(6, 13),
    PlayerColor.yellow: Offset(13, 8),
  };

  // Paths (Unchanged)
  static final List<Offset> bluePath = [
    Offset(6, 13), Offset(6, 12), Offset(6, 11), Offset(6, 10), Offset(6, 9),
    Offset(5, 8), Offset(4, 8), Offset(3, 8), Offset(2, 8), Offset(1, 8),
    Offset(0, 8), Offset(0, 7), Offset(0, 6), Offset(1, 6), Offset(2, 6),
    Offset(3, 6), Offset(4, 6), Offset(5, 6), Offset(6, 5), Offset(6, 4),
    Offset(6, 3), Offset(6, 2), Offset(6, 1), Offset(6, 0), Offset(7, 0),
    Offset(8, 0), Offset(8, 1), Offset(8, 2), Offset(8, 3), Offset(8, 4),
    Offset(8, 5), Offset(9, 6), Offset(10, 6), Offset(11, 6),Offset(12, 6),
    Offset(13, 6),Offset(14, 6),Offset(14, 7),Offset(14, 8),Offset(13, 8),
    Offset(12, 8),Offset(11, 8),Offset(10, 8),Offset(9, 8), Offset(8, 9),
    Offset(8, 10),Offset(8, 11),Offset(8, 12),Offset(8, 13),Offset(8, 14),
    Offset(7, 14),Offset(7, 13),Offset(7, 12),Offset(7, 11),Offset(7, 10),Offset(7, 9),Offset(7, 8),
  ];

  static final List<Offset> yellowPath = [
    Offset(13, 8), Offset(12, 8), Offset(11, 8), Offset(10, 8), Offset(9, 8),
    Offset(8, 9), Offset(8, 10), Offset(8, 11), Offset(8, 12), Offset(8, 13),
    Offset(8, 14), Offset(7, 14), Offset(6, 14), Offset(6, 13), Offset(6, 12),
    Offset(6, 11), Offset(6, 10), Offset(6, 9), Offset(5, 8), Offset(4, 8),
    Offset(3, 8), Offset(2, 8), Offset(1, 8), Offset(0, 8), Offset(0, 7),
    Offset(0, 6), Offset(1, 6), Offset(2, 6), Offset(3, 6), Offset(4, 6),
    Offset(5, 6), Offset(6, 5), Offset(6, 4), Offset(6, 3), Offset(6, 2),
    Offset(6, 1), Offset(6, 0), Offset(7, 0), Offset(8, 0), Offset(8, 1),
    Offset(8, 2), Offset(8, 3), Offset(8, 4), Offset(8, 5), Offset(9, 6),
    Offset(10, 6), Offset(11, 6),Offset(12, 6), Offset(13, 6),Offset(14, 6),
    Offset(14, 7),Offset(13, 7), Offset(12, 7), Offset(11, 7), Offset(10, 7), Offset(9, 7),
    Offset(8, 7)
  ];

  static final List<Offset> redPath = [
    Offset(1, 6), Offset(2, 6), Offset(3, 6), Offset(4, 6), Offset(5, 6),
    Offset(6, 5), Offset(6, 4), Offset(6, 3), Offset(6, 2), Offset(6, 1),
    Offset(6, 0), Offset(7, 0), Offset(8, 0), Offset(8, 1), Offset(8, 2),
    Offset(8, 3), Offset(8, 4), Offset(8, 5), Offset(9, 6), Offset(10, 6),
    Offset(11, 6),Offset(12, 6),Offset(13, 6),Offset(14, 6),Offset(14, 7),
    Offset(14, 8),Offset(13, 8), Offset(12, 8),Offset(11, 8),Offset(10, 8),
    Offset(9, 8),Offset(8, 9), Offset(8, 10),Offset(8, 11),Offset(8, 12),
    Offset(8, 13),Offset(8, 14),Offset(7, 14),Offset(6, 14),Offset(6, 13),
    Offset(6, 12), Offset(6, 11), Offset(6, 10), Offset(6, 9), Offset(5, 8),
    Offset(4, 8), Offset(3, 8), Offset(2, 8), Offset(1, 8), Offset(0, 8),
    Offset(0, 7), Offset(1, 7),Offset(2, 7),Offset(3, 7),Offset(4, 7),Offset(5, 7),Offset(6, 7),
  ];

  static final List<Offset> greenPath = [
    Offset(8, 1), Offset(8, 2), Offset(8, 3), Offset(8, 4), Offset(8, 5),
    Offset(9, 6), Offset(10, 6), Offset(11, 6), Offset(12, 6), Offset(13, 6),
    Offset(14, 6), Offset(14, 7), Offset(14, 8), Offset(13, 8), Offset(12, 8),Offset(11, 8),Offset(10, 8),
    Offset(9, 8),Offset(8, 9), Offset(8, 10),Offset(8, 11),Offset(8, 12),
    Offset(8, 13),Offset(8, 14),Offset(7, 14),Offset(6, 14),Offset(6, 13),
    Offset(6, 12), Offset(6, 11), Offset(6, 10), Offset(6, 9), Offset(5, 8),
    Offset(4, 8), Offset(3, 8), Offset(2, 8), Offset(1, 8), Offset(0, 8), Offset(0, 7),
    Offset(0, 6), Offset(1, 6), Offset(2, 6), Offset(3, 6), Offset(4, 6),
    Offset(5, 6), Offset(6, 5), Offset(6, 4), Offset(6, 3), Offset(6, 2),
    Offset(6, 1), Offset(6, 0),Offset(7, 0),Offset(7, 1),Offset(7, 2),Offset(7, 3),Offset(7, 4),Offset(7, 5),Offset(7, 6),
  ];


  @override
  void initState() {
    super.initState();
    _initializePawns();
    _loadSettings();
    _listenToGameUpdates();
  }

  // Load settings from SharedPreferences
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      gameMusic = prefs.getBool('gameMusic') ?? false;
      gameSound = prefs.getBool('gameSound') ?? false;
      messageSound = prefs.getBool('messageSound') ?? false;
      vibrations = prefs.getBool('vibrations') ?? true;
    });
  }

  // --- Sound and Helper Methods with Settings Integration ---
  Future<void> _playSound(String soundPath) async {
    // Check if game sound is enabled
    if (!gameSound) return;

    try {
      await _audioPlayer.play(AssetSource(soundPath));
    } catch (e) {
      print('Error playing sound: $e');
    }
  }

  // Vibration method with settings check
  Future<void> _triggerVibration() async {
    if (!vibrations) return;

    try {
      await HapticFeedback.mediumImpact();
    } catch (e) {
      print('Error triggering vibration: $e');
    }
  }

  Future<void> _playDiceRollSound() async {
    await _playSound('sounds/roll_the_dice.mp3');
    await _triggerVibration();
  }

  Future<void> _playMoveSound() async {
    await _playSound('sounds/move.wav');
    await _triggerVibration();
  }

  Future<void> _playLaughSound() async {
    await _playSound('sounds/laugh.mp3');
  }

  Future<void> _playSafeSpotSound() async {
    await _playSound('sounds/ludo_small_win_home.mp3');
  }

  bool _isSafeSpot(Offset p) => safeSpots.any((s) => s.dx == p.dx && s.dy == p.dy);
  bool _isHomePosition(Offset p, PlayerColor c) => homePositions[c] == p;

  void _initializePawns() {
    final List<Map<String, dynamic>> pawnConfig = [
      {'color': PlayerColor.red, 'path': redPath, 'home': Offset(1, 6)},
      {'color': PlayerColor.green, 'path': greenPath, 'home': Offset(8, 1)},
      {'color': PlayerColor.blue, 'path': bluePath, 'home': Offset(6, 13)},
      {'color': PlayerColor.yellow, 'path': yellowPath, 'home': Offset(13, 8)},
    ];

    for (var config in pawnConfig) {
      for (int i = 0; i < 4; i++) {
        final color = config['color'] as PlayerColor;
        pawns.add(Pawn(
          id: '${color.name}_$i',
          color: color,
          path: config['path'],
          homeOffset: config['home'],
        ));
      }
    }
  }

  void _listenToGameUpdates() {
    _webSocketSubscription = widget.webSocketService.messages.listen((message) {
      final gameStatus = message['data']?['gameStatus'];
      print("GAME STATUS RECEIVED: $message for ${widget.currentPlayerSessionId}");

      // +++ MODIFIED: Handle both 'game_ended' and old 'finished' status
      if (message['type'] == 'game_ended' || (message['type'] == 'state' && gameStatus == 'finished')) {
        _webSocketSubscription?.cancel(); // Stop listening

        final gameDataJson = jsonEncode(message['data']);
        SharedPreferences.getInstance().then((prefs) {
          prefs.setString('game_result_data', gameDataJson);
          print("🔐 Game result saved to SharedPreferences:");
          print(gameDataJson);
        });

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;

          showGeneralDialog(
            context: context,
            barrierDismissible: false,
            barrierLabel: "Result",
            barrierColor: Colors.black.withOpacity(0.4),
            transitionDuration: const Duration(milliseconds: 300),
            pageBuilder: (_, __, ___) {
              return Scaffold(
                backgroundColor: Colors.transparent,
                body: Stack(
                  children: [
                    BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(color: Colors.black.withOpacity(0.2)),
                    ),
                    FirstScreen(
                      normalizedPlayers: widget.normalizedPlayers,
                      playerSessionId: widget.currentPlayerSessionId, // Use the correct ID
                      gameData: message['data'],
                    ),
                  ],
                ),
              );
            },
          );
        });

        return;
      }

      // ✅ Game ongoing: Handle game state
      if (message['type'] == 'state_update' || message['type'] == 'state') {
        final playerData = message['data']['players'];

        if (message['data']['currentTurn'] != null) {
          activePlayerSessionId = message['data']['currentTurn'];
        }

        for (Map player in widget.normalizedPlayers) {
          final playerSessionId = player['sessionId'];
          if (playerData[playerSessionId] == null) continue;

          final serverPawns = playerData[playerSessionId]["pawns"];
          final score = playerData[playerSessionId]["score"].toString();
          final startIndex = player['startIndex'];

          PlayerColor color;
          String scoreTarget;

          switch (startIndex) {
            case 0:
              color = PlayerColor.blue;
              scoreTarget = 'blueScore';
              break;
            case 13:
              color = PlayerColor.red;
              scoreTarget = 'redScore';
              break;
            case 26:
              color = PlayerColor.green;
              scoreTarget = 'greenScore';
              break;
            case 39:
              color = PlayerColor.yellow;
              scoreTarget = 'yellowScore';
              break;
            default:
              continue;
          }

          if (mounted) {
            setState(() {
              switch (scoreTarget) {
                case 'blueScore':
                  blueScore = "score: $score";
                  break;
                case 'redScore':
                  redScore = "score: $score";
                  break;
                case 'greenScore':
                  greenScore = "score: $score";
                  break;
                case 'yellowScore':
                  yellowScore = "score: $score";
                  break;
              }
            });
          }

          for (int i = 0; i < serverPawns.length; i++) {
            final pawnId = '${color.name}_$i';
            final targetPawnIndex = pawns.indexWhere((p) => p.id == pawnId);
            if (targetPawnIndex == -1) continue;
            final localPawn = pawns[targetPawnIndex];
            final serverPosition = serverPawns[i]['position'];
            if (localPawn.currentIndex != serverPosition) {
              _animatePawnMove(pawnId, serverPosition);
            }
          }
        }
      }

      // ✅ Dice sound on roll
      else if (message['type'] == 'dice_result') {
        _playDiceRollSound();
      }
    });
  }

  Future<void> _animatePawnMove(String pawnId, int targetIndex) async {
    final pawnIndex = pawns.indexWhere((p) => p.id == pawnId);
    if (pawnIndex == -1) return;

    final pawnToMove = pawns[pawnIndex];
    int current = pawnToMove.currentIndex;
    final step = (targetIndex > current) ? 1 : -1;

    for (int i = current; i != targetIndex; i += step) {
      await Future.delayed(const Duration(milliseconds: 250));
      if (!mounted) return;

      final nextIndex = i + step;
      final newGridOffset = pawnToMove.path[nextIndex];

      setState(() {
        pawnToMove.currentIndex = nextIndex;
        pawnToMove.currentGridOffset = newGridOffset;
      });

      _playMoveSound();

      if (_isSafeSpot(newGridOffset)) {
        _playSafeSpotSound();
      } else if (_isHomePosition(newGridOffset, pawnToMove.color)) {
        _playLaughSound();
      }
    }
  }

  void _sendMoveRequest(PlayerColor color, int pawnIndex) {
    // Trigger vibration when player taps to move
    _triggerVibration();

    widget.webSocketService.sendMessage({
      "type": "move",
      "data": {"pawnIndex": pawnIndex}
    });
  }

  bool _isPawnFromActivePlayer(Pawn pawn) {
    if (activePlayerSessionId == null) return true;

    for (Map player in widget.normalizedPlayers) {
      if (player['sessionId'] == activePlayerSessionId) {
        final startIndex = player['startIndex'];
        PlayerColor expectedColor;
        switch (startIndex) {
          case 0: expectedColor = PlayerColor.blue; break;
          case 13: expectedColor = PlayerColor.red; break;
          case 26: expectedColor = PlayerColor.green; break;
          case 39: expectedColor = PlayerColor.yellow; break;
          default: return false;
        }
        return pawn.color == expectedColor;
      }
    }
    return false;
  }

  @override
  void dispose() {
    _webSocketSubscription?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double boardSize =
          min(constraints.maxWidth, constraints.maxHeight);
          final double tile = boardSize / 15;

          return Center(
            child: SizedBox(
              width: tile * 15,
              height: tile * 15,
              child: Stack(
                children: [
                  CustomPaint(
                    size: Size(tile * 15, tile * 15),
                    painter: _LudoPainter(
                      tile: tile,
                      blueScore: blueScore,
                      redScore: redScore,
                      greenScore: greenScore,
                      yellowScore: yellowScore,
                    ),
                  ),
                  ..._buildPawnWidgets(tile),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _buildPawnWidgets(double tile) {
    double basePawnSize = tile * 2.1;
    double groupedPawnSize = tile * 1.2;

    // This logic is simplified; it will always show all pawns.
    // In a real game, you might want to filter based on activePlayerSessionId.
    final List<Pawn> displayPawns = pawns;

    final Map<String, List<Pawn>> pawnsByGrid = {};
    for (var p in displayPawns) {
      final key = '${p.currentGridOffset.dx},${p.currentGridOffset.dy}';
      pawnsByGrid.putIfAbsent(key, () => []).add(p);
    }

    List<Widget> widgets = [];
    for (var entry in pawnsByGrid.entries) {
      final pawnsAtSameOffset = entry.value;
      final Offset baseOffset = pawnsAtSameOffset.first.currentGridOffset;

      for (int i = 0; i < pawnsAtSameOffset.length; i++) {
        final pawn = pawnsAtSameOffset[i];
        String assetPath;
        switch (pawn.color) {
          case PlayerColor.red: assetPath = 'assets/tokens/red_token.svg'; break;
          case PlayerColor.green: assetPath = 'assets/tokens/green_token.svg'; break;
          case PlayerColor.blue: assetPath = 'assets/tokens/blue_token.svg'; break;
          case PlayerColor.yellow: assetPath = 'assets/tokens/yellow_token.svg'; break;
        }

        int pawnIndex = int.parse(pawn.id.split('_').last);
        const gridOffsets = [Offset(-1, -1), Offset(1, -1), Offset(-1, 1), Offset(1, 1)];
        final isGrouped = pawnsAtSameOffset.length > 1;
        final size = isGrouped ? groupedPawnSize : basePawnSize;
        final visualOffset = (size - tile) / 2;
        Offset shift = Offset.zero;
        if (isGrouped) {
          shift = i < gridOffsets.length ? gridOffsets[i] * (tile * 0.2) : Offset((i - 2) * 4.0, (i - 2) * 4.0);
        }

        final left = baseOffset.dx * tile - visualOffset + shift.dx;
        final top = baseOffset.dy * tile - visualOffset + shift.dy;

        widgets.add(
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            left: left,
            top: top,
            child: GestureDetector(
              onTap: () => _sendMoveRequest(pawn.color, pawnIndex),
              child: SvgPicture.asset(assetPath, width: size, height: size),
            ),
          ),
        );
      }
    }
    return widgets;
  }
}


// --- Ludo Painter Class (Unchanged) ---
// ... (The _LudoPainter class remains exactly the same, so I am omitting it for brevity)
class _LudoPainter extends CustomPainter {
  final double tile;
  final String yellowScore, greenScore, redScore, blueScore;

  _LudoPainter({
    required this.tile,
    required this.yellowScore,
    required this.blueScore,
    required this.redScore,
    required this.greenScore,
  });

  final List<Offset> safeSpots = const [
    Offset(6, 2), Offset(8, 12), Offset(2, 8), Offset(12, 6),
  ];

  final List<Map<String, dynamic>> arrowSpots = const [
    {'position': Offset(6.4, 0), 'color': Color(0xFF34E734), 'arrow': '↲', 'angle': 270.0},
    {'position': Offset(14, 6.4), 'color': Color(0xFFFFEA00), 'arrow': '↲', 'angle': 0.0},
    {'position': Offset(7.6, 14), 'color': Color(0xFF14DCFF), 'arrow': '↲', 'angle': 90.0},
    {'position': Offset(0, 7.2), 'color': Color(0xFFD13333), 'arrow': '↱', 'angle': 0.0},
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint();
    final stroke = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final colors = {
      'red': const Color(0xFFD13333),
      'white': Colors.white,
      'green': const Color(0xFF34E734),
      'yellow': const Color(0xFFFFEA00),
      'blue': const Color(0xFF14DCFF),
    };

    final homeSize = tile * 6;
    final textStyle = TextStyle(color: Colors.black, fontSize: tile * 0.6, fontWeight: FontWeight.bold);

    void drawHomeSquare(double left, double top, Color color, String label, Color borderColor) {
      paint.color = color;
      canvas.drawRect(Rect.fromLTWH(left, top, homeSize, homeSize), paint);
      paint.color = Colors.white;
      final innerSize = tile * 4;
      final innerLeft = left + (homeSize - innerSize) / 2;
      final innerTop = top + (homeSize - innerSize) / 2;
      canvas.drawRect(Rect.fromLTWH(innerLeft, innerTop, innerSize, innerSize), paint);
      final circleRadius = tile * 1.5;
      final circleCenter = Offset(innerLeft + innerSize / 2, innerTop + innerSize / 2);
      paint.color = Colors.white;
      canvas.drawCircle(circleCenter, circleRadius, paint);
      canvas.drawCircle(circleCenter, circleRadius,
          Paint()..color = borderColor..style = PaintingStyle.stroke..strokeWidth = 2);
      final tp = TextPainter(
        text: TextSpan(text: label, style: textStyle),
        textAlign: TextAlign.center, textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas,
          Offset(circleCenter.dx - tp.width / 2, circleCenter.dy - tp.height / 2));
    }

    drawHomeSquare(tile * 9, tile * 9, colors['yellow']!, yellowScore, Colors.orange);
    drawHomeSquare(tile * 9, 0, colors['green']!, greenScore, Colors.green);
    drawHomeSquare(0, tile * 9, colors['blue']!, blueScore, Colors.blue);
    drawHomeSquare(0, 0, colors['red']!, redScore, Colors.red);

    final center = Offset(tile * 7.5, tile * 7.5);

    void drawTriangle(Color color, Offset p1, Offset p2) {
      paint.color = color;
      final path = Path()..moveTo(center.dx, center.dy)..lineTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy)..close();
      canvas.drawPath(path, paint);
    }

    drawTriangle(colors['green']!, Offset(tile * 6, tile * 6), Offset(tile * 9, tile * 6));
    drawTriangle(colors['yellow']!, Offset(tile * 9, tile * 6), Offset(tile * 9, tile * 9));
    drawTriangle(colors['red']!, Offset(tile * 6, tile * 9), Offset(tile * 6, tile * 6));
    drawTriangle(colors['blue']!, Offset(tile * 6, tile * 9), Offset(tile * 9, tile * 9));
    canvas.drawRect(Rect.fromLTWH(tile * 6, tile * 6, tile * 3, tile * 3),
        Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = 2);

    for (int i = 0; i < 15; i++) {
      for (int j = 0; j < 15; j++) {
        final isInHome = (i < 6 && j < 6) || (i >= 9 && j < 6) || (i < 6 && j >= 9) || (i >= 9 && j >= 9);
        final isInCenter = i >= 6 && i < 9 && j >= 6 && j < 9;
        if (isInHome || isInCenter) continue;

        Color? color = colors['white'];

        if (i == 7 && j >= 1 && j < 6) color = colors['green'];
        if (j == 7 && i >= 1 && i < 6) color = colors['red'];
        if (i == 7 && j > 8 && j < 14) color = colors['blue'];
        if (j == 7 && i > 8 && i < 14) color = colors['yellow'];

        if (i == 8 && j == 1) color = colors['green'];
        if (j == 6 && i == 1) color = colors['red'];
        if (i == 6 && j == 13) color = colors['blue'];
        if (j == 8 && i == 13) color = colors['yellow'];

        paint.color = color!;
        canvas.drawRect(Rect.fromLTWH(i * tile, j * tile, tile, tile), paint);
        canvas.drawRect(Rect.fromLTWH(i * tile, j * tile, tile, tile), stroke);
      }
    }

    _drawStars(canvas);
    _drawArrows(canvas);
  }

  void _drawStars(Canvas canvas) {
    final starStyle = TextStyle(color: Colors.black.withOpacity(0.5), fontSize: tile * 0.7);
    final starPainter = TextPainter(
      text: TextSpan(text: '☆', style: starStyle),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout();

    for (final spot in safeSpots) {
      final offset = Offset(
        (spot.dx * tile) + (tile - starPainter.width) / 2,
        (spot.dy * tile) + (tile - starPainter.height) / 2,
      );
      starPainter.paint(canvas, offset);
    }
  }

  void _drawArrows(Canvas canvas) {
    for (final arrowData in arrowSpots) {
      final position = arrowData['position'] as Offset;
      final color = arrowData['color'] as Color;
      final arrowSymbol = arrowData['arrow'] as String;
      final angle = (arrowData['angle'] as double) * pi / 180;

      final arrowStyle = TextStyle(
        color: color,
        fontSize: tile * 1.5,
        fontWeight: FontWeight.bold,
        shadows: [
          Shadow(
            offset: Offset(1, 0),
            blurRadius: 1,
            color: Colors.black.withOpacity(0.3),
          ),
        ],
      );

      final arrowPainter = TextPainter(
        text: TextSpan(text: arrowSymbol, style: arrowStyle),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout();

      final baseOffset = Offset(
        (position.dx * tile) + (tile - arrowPainter.width) / 2,
        (position.dy * tile) + (tile - arrowPainter.height) / 2,
      );

      final rotationCenter = Offset(
        baseOffset.dx + arrowPainter.width / 2,
        baseOffset.dy + arrowPainter.height / 2,
      );

      canvas.save();
      canvas.translate(rotationCenter.dx, rotationCenter.dy);
      canvas.rotate(angle);
      canvas.translate(-rotationCenter.dx, -rotationCenter.dy);
      arrowPainter.paint(canvas, baseOffset);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
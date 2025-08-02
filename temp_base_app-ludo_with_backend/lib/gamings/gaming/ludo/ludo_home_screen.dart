import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:playniya_app/gamings/gaming/ludo/player_cards.dart';
import '../data/service/ludo_web_socket_service.dart';
import 'ludo_screen.dart';
import 'ludo_settings.dart';

class LudoHomeScreen extends StatefulWidget {
  final String matchOptionId;
  final num bettingAmount;
  final num winningAmount;
  final int numberOfPlayers;
  final String userName;
  final String userUniqueId;
  final WebSocketService webSocketService;
  final List<Map<String, dynamic>> players;
  final Map<String, dynamic>? gameData;
  final String currentRoomId;
  final String mySessionId;

  const LudoHomeScreen({
    super.key,
    required this.matchOptionId,
    required this.mySessionId,
    required this.currentRoomId,
    required this.bettingAmount,
    required this.winningAmount,
    required this.numberOfPlayers,
    required this.userName,
    required this.userUniqueId,
    required this.webSocketService,
    required this.players,
    this.gameData,
  });

  @override
  State<LudoHomeScreen> createState() => _LudoHomeScreenState();
}

class _LudoHomeScreenState extends State<LudoHomeScreen> {
  late List<Map<String, dynamic>> _playerSlots;
  StreamSubscription? _webSocketSubscription;
  String? _currentPlayerId,
      currentGameStatus,
      currentActivePlayer,
      myPlayerId,
      mySessionId,
      currentRoomId;
  bool? isBoardSetupDone;
  Map<String, dynamic>? _gameState;
  // JSON data storage variable in server
  Map<String, dynamic> serverJsonData = {};

  // Countdown timer variables
  Timer? _countdownTimer;
  int _timeLeft = 180; // 3 minutes in seconds
  bool _isTimerRunning = false;

  @override
  void initState() {
    super.initState();
    _initializeEmptySlots();
    currentRoomId = widget.currentRoomId;
    mySessionId = widget.mySessionId;
    // First setup initial player layout
    _setupPlayerLayout(widget.players);

    // Then check if gameData exists and update immediately
    if (widget.gameData != null) {
      _updateStateFromData(widget.gameData!);
    }
    _requestCurrentGameState();
    // Start listening to WebSocket updates
    _listenToGameUpdates();

    // Start the countdown timer
    _startCountdownTimer();
  }

  @override
  void dispose() {
    _webSocketSubscription?.cancel();
    _countdownTimer?.cancel(); // Cancel timer when disposing
    super.dispose();
  }

  // Start countdown timer
  void _startCountdownTimer() {
    if (_isTimerRunning) return;

    _isTimerRunning = true;
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() {
          _timeLeft--;
        });
      } else {
        // Timer finished
        timer.cancel();
        _isTimerRunning = false;
        _handleTimerExpired();
      }
    });
  }

  // Stop countdown timer
  void _stopCountdownTimer() {
    _countdownTimer?.cancel();
    _isTimerRunning = false;
  }

  // Reset countdown timer
  void _resetCountdownTimer({int newTime = 300}) {
    _stopCountdownTimer();
    setState(() {
      _timeLeft = newTime;
    });
    _startCountdownTimer();
  }

  // Handle when timer expires
  void _handleTimerExpired() {
    if (kDebugMode) {
      print("⏰ Timer expired!");
    }
    // Add your logic here for when timer expires
    // For example: auto-play turn, show timeout message, etc.
  }

  // Format time for display (MM:SS)
  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _initializeEmptySlots() {
    _playerSlots = List.generate(
      4,
      (index) => {
        'name': 'NA',
        'image': 'null',
        'uniqueId': 'null',
        'color': 'red',
        'score': 0,
        'isBlocked': false,
        'startIndex': 0,
        'player_active': false,
        'lives': 0,
        'pawns': [],
        'isCurrentUser': false,
        'isEmpty': true,
        'isCurrentTurn': false,
      },
    );
    isBoardSetupDone = false;
    print(_playerSlots);
  }

  List<Map<String, dynamic>> playersBaseData = [];
  List<Map<String, dynamic>> normalizedPlayers = [];
  int totalPositions = 52;

  //Recives State Of Current Game  --> message['data']
  void _updateBoardDataStatus(data) {
    if (data['gameStatus'] == 'finished') {
      // Navigator.pop(context);
    } else {
      print("Game Updated Status Recived");
      print("Current Board Setup Status is :  $isBoardSetupDone");
      if (isBoardSetupDone == false) {
        serverJsonData = data ?? {};
        if (serverJsonData != {}) {
          // Filtering player base data
          _assigningCorrectPosion(serverJsonData);
          _updateStateFromData(serverJsonData);
          print("Board Setup Successfully Done");
        } else {
          print("Data not received");
        }
        isBoardSetupDone = true;
      } else {
        if (data != serverJsonData) {
          serverJsonData = data;
          _updateStateFromData(serverJsonData);
          print("Board Updated Successfully");
        }
      }
      currentGameStatus = data['gameStatus'];
      currentActivePlayer = data['currentPlayer'];
    }
  }

  void _assigningCorrectPosion(data) {
    if (data['players'] is Map) {
      data['players'].forEach((key, value) {
        playersBaseData.add({
          'sessionId': key,
          'name': value['name'],
          'startIndex': value['startIndex'],
          'uniqueId': value['uniqueId'],
        });
      });

      int myBasePosition = data['players'][mySessionId]['startIndex'];

      normalizedPlayers =
          playersBaseData.map((player) {
            int originalStartIndex = player['startIndex'];
            int normalizedStartIndex =
                (originalStartIndex - myBasePosition + totalPositions) %
                totalPositions;

            return {
              'sessionId': player['sessionId'],
              'name': player['name'],
              'startIndex': normalizedStartIndex,
              'uniqueId': player['uniqueId'],
            };
          }).toList();

      // Output result
      normalizedPlayers.forEach((player) {
        print('${player['name']} -> startIndex: ${player['startIndex']}');
      });

      normalizedPlayers.sort((a, b) {
        int startA =
            a['startIndex'] is int
                ? a['startIndex']
                : int.parse(a['startIndex'].toString());
        int startB =
            b['startIndex'] is int
                ? b['startIndex']
                : int.parse(b['startIndex'].toString());
        return startA.compareTo(startB);
      });

      print(normalizedPlayers);
    } else {
      print("Not a key");
    }
  }

  // Request current game state immediately when screen loads
  void _requestCurrentGameState() {
    try {
      widget.webSocketService.sendMessage({'type': 'match_status'});

      if (kDebugMode) {
        print("🎲 [Requested current game state]");
      }
    } catch (e) {
      if (kDebugMode) {
        print("🎲 [Error requesting game state]: $e");
      }
    }
  }

  void _listenToGameUpdates() {
    _webSocketSubscription = widget.webSocketService.messages.listen((message) {
      if (kDebugMode) {
        print("🎲 [LudoHomeScreen Received]: $message");
      }

      if (message is Map<String, dynamic>) {
        // Handle different message types
        print(message['type']);
        switch (message['type']) {
          case 'countdown':
            // Handle server-sent countdown
            _handleServerCountdown(message['data']);
            break;
          case 'current_status':
            //Reciving current status and passing to update board
            _updateBoardDataStatus(message['data']);

          case 'state_update':
            _updateBoardDataStatus(message['data']);

          case 'state':
            _updateBoardDataStatus(message['data']);

          case 'game_status':
            // Game status data ko bhi store
            if (message['data'] != null) {
              serverJsonData['game_status'] = message['data'];
              print("=== GAME STATUS JSON DATA ===");
              print(serverJsonData['game_status']);
              print("============================");
            }

            if (message['data']['status'] == 'in-progress') {
              setState(() {
                isServerCountdownActive = false;
              });
            }
          case 'current_state':
            final data = message['data'];
            if (data != null) {
              serverJsonData['current_state'] = data;
              print("=== CURRENT STATE JSON DATA ===");
              print(serverJsonData['current_state']);
              print("==============================");

              _updateStateFromData(data);
            }
            break;
          case 'turn_change':
            if (message['data'] != null) {
              serverJsonData['turn_change'] = message['data'];
              print("=== TURN CHANGE JSON DATA ===");
              print(serverJsonData['turn_change']);
              print("============================");
            }
            _handleTurnChange(message['data']);
            break;
          case 'player_joined':
            if (message['data'] != null) {
              serverJsonData['player_joined'] = message['data'];
              print("=== PLAYER JOINED JSON DATA ===");
              print(serverJsonData['player_joined']);
              print("==============================");
            }
            _handlePlayerJoined(message['data']);
            break;
        }
      }
    });
  }

  String statusMessage = 'WAITING FOR YOUR OPPONENT';
  bool isServerCountdownActive = true;
  int countdownSeconds = 3;

  void _handleServerCountdown(dynamic data) {
    if (data == null || !isServerCountdownActive) return;

    // Countdown data को store करना
    serverJsonData['countdown'] = data;
    print("=== COUNTDOWN JSON DATA ===");
    print(serverJsonData['countdown']);
    print("==========================");

    final int count = data['count'] ?? 0;

    if (mounted) {
      setState(() {
        countdownSeconds = count;
        if (count > 0) {
          statusMessage = 'Game starting in $count...';
          debugPrint("⏰ [SERVER COUNTDOWN]: $count");
        } else {
          statusMessage = 'Starting game now!';
          isServerCountdownActive = false;
        }
      });
    }

    if (count == 0) {
      Future.delayed(const Duration(milliseconds: 500), () {});
    }
  }

  void _handleTurnChange(Map<String, dynamic>? data) {
    if (data != null && mounted) {
      setState(() {
        _currentPlayerId = data['currentPlayer'];
        _updatePlayerTurns();

        // Reset timer when turn changes
        if (_isCurrentUserTurn()) {
          _resetCountdownTimer(); // Reset to 300 seconds for new turn
        }
      });
    }
  }

  void _handlePlayerJoined(Map<String, dynamic>? data) {
    if (data != null && mounted) {
      // Update player list when new player joins
      _updateStateFromData(data);
    }
  }

  void _updatePlayerTurns() {
    // Update turn indicators for all player slots
    for (int i = 0; i < _playerSlots.length; i++) {
      _playerSlots[i]['isCurrentTurn'] =
          _playerSlots[i]['uniqueId'] == _currentPlayerId;
    }
  }

  void _updateStateFromData(Map<String, dynamic> data) {
    if (!mounted) return;

    setState(() {
      _gameState = data;
      _currentPlayerId = data['currentPlayer'];

      if (data['players'] is Map<String, dynamic>) {
        final playersMap = data['players'] as Map<String, dynamic>;
        final newPlayers = <Map<String, dynamic>>[];

        for (var plyr in normalizedPlayers) {
          newPlayers.add({
            'id': plyr['sessionId'],
            'name': plyr['name'],
            'image': _getPlayerImage(
              getColorByStartIndex(plyr['startIndex']) ?? 'null.com',
            ),
            'color': getColorByStartIndex(plyr['startIndex']),
          });
        }
        print("Setting up player data");
        _setupPlayerLayout(newPlayers);
      }

      // Update turn indicators
      _updatePlayerTurns();
    });

    if (kDebugMode) {
      print("🎲 [Game state updated] Current player: $_currentPlayerId");
      print("🎲 [Player slots]: $_playerSlots");
    }
  }

  String getColorByStartIndex(int startIndex) {
    if (startIndex == 0) {
      return 'blue';
    } else if (startIndex == 13) {
      return 'red';
    } else if (startIndex == 26) {
      return 'green';
    } else if (startIndex == 39) {
      return 'yellow';
    } else {
      return 'Unknown';
    }
  }

  void _setupPlayerLayout(List<Map<String, dynamic>> currentPlayers) {
    if (kDebugMode) {
      print("--- Updating Ludo Layout ---");
      print("Players received: $currentPlayers");
    }

    if (currentPlayers.isEmpty) {
      if (kDebugMode) print("No players to setup");
      return;
    }

    int currentUserIndex = currentPlayers.indexWhere(
      (p) => p['id'] == widget.userUniqueId,
    );

    if (currentUserIndex == -1) {
      if (kDebugMode) print("Warning: Current user not in list.");
      // If current user not found, just assign players sequentially
      for (int i = 0; i < currentPlayers.length && i < 4; i++) {
        _assignPlayerToSlot(i, currentPlayers[i]);
      }
      return;
    }

    final Map<String, dynamic> currentUser = currentPlayers[currentUserIndex];

    // Get other players and sort them
    List<Map<String, dynamic>> otherPlayers =
        currentPlayers.where((p) => p['id'] != widget.userUniqueId).toList();
    otherPlayers.sort(
      (a, b) => (a['id'] as String).compareTo(b['id'] as String),
    );

    final List<Map<String, dynamic>> sortedPlayers = [
      currentUser,
      ...otherPlayers,
    ];

    // Position players based on game rules
    if (widget.numberOfPlayers == 1) {
      // For 2 players: current user at bottom-left (slot 2), opponent at top-right (slot 1)
      if (sortedPlayers.isNotEmpty)
        _assignPlayerToSlot(2, sortedPlayers[0]); // Current user
      if (sortedPlayers.length > 1)
        _assignPlayerToSlot(1, sortedPlayers[1]); // Opponent
    } else {
      // For 4 players: distribute in all corners
      if (sortedPlayers.isNotEmpty)
        _assignPlayerToSlot(2, sortedPlayers[0]); // Current user - bottom left
      if (sortedPlayers.length > 1)
        _assignPlayerToSlot(0, sortedPlayers[1]); // Top left
      if (sortedPlayers.length > 2)
        _assignPlayerToSlot(1, sortedPlayers[2]); // Top right
      if (sortedPlayers.length > 3)
        _assignPlayerToSlot(3, sortedPlayers[3]); // Bottom right
    }

    if (kDebugMode) {
      print("Player layout setup complete");
      print("Current player ID: $_currentPlayerId");
    }
  }

  void _assignPlayerToSlot(int slotIndex, Map<String, dynamic> playerData) {
    if (slotIndex < 0 || slotIndex >= 4) return;

    final playerId = playerData['id'] ?? '';
    final isCurrentTurn = playerId == _currentPlayerId;

    _playerSlots[slotIndex] = {
      'name': playerData['name'] ?? 'Player',
      'image': playerData['image'] ?? 'assets/match_macking/j.png',
      'isCurrentUser': playerId == widget.userUniqueId,
      'isEmpty': false,
      'isCurrentTurn': isCurrentTurn,
      'uniqueId': playerId,
      'color': playerData['color'] ?? '',
    };

    if (kDebugMode) {
      print("🎲 Assigned slot $slotIndex: ${_playerSlots[slotIndex]}");
    }
  }

  // Helper functions
  String _getPlayerImage(String? color) {
    switch (color) {
      case 'red':
        return 'assets/match_macking/j.png';
      case 'blue':
        return 'assets/match_macking/k.png';
      case 'green':
        return 'assets/match_macking/l.png';
      case 'yellow':
        return 'assets/match_macking/j.png';
      default:
        return 'assets/match_macking/j.png';
    }
  }

  String _getPlayerNameById(String playerId) {
    final slot = _playerSlots.firstWhere(
      (s) => s['uniqueId'] == playerId,
      orElse: () => {'name': '...'},
    );
    return slot['name'] as String;
  }

  Color _getFlutterColor(String? colorString) {
    switch (colorString?.toLowerCase()) {
      case 'red':
        return const Color(0xFFD32F2F);
      case 'blue':
        return const Color(0xFF1976D2);
      case 'green':
        return const Color(0xFF388E3C);
      case 'yellow':
        return const Color(0xFFFBC02D);
      default:
        return Colors.grey[700]!;
    }
  }

  // Check if current user's turn
  bool _isCurrentUserTurn() {
    return _currentPlayerId == widget.userUniqueId;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/animation/BG.png', fit: BoxFit.cover),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: FullLudoBoard(
                webSocketService: widget.webSocketService,
                normalizedPlayers: normalizedPlayers,
                currentPlayerSessionId: widget.mySessionId,
              ),
            ),
          ),
          SafeArea(
            child: Stack(
              children: [
                // Settings and sound icons
                Positioned(
                  top: 16,
                  right: 16,
                  child: Row(
                    children: [

                      const Icon(Icons.volume_off, size: 26, color: Colors.white),
                      const SizedBox(width: 12),

                      GestureDetector(
                        onTap: () {
                          showGeneralDialog(
                            context: context,
                            barrierLabel: "Settings",
                            barrierDismissible: true,
                            barrierColor: Colors.black.withOpacity(0.5),
                            transitionDuration: const Duration(milliseconds: 200),
                            pageBuilder: (_, __, ___) {
                              return BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                                child: Center(child: SettingsPopup(
                                  matchOptionId: widget.matchOptionId,
                                  userUniqueId: widget.userUniqueId,
                                  webSocketService: widget.webSocketService,
                                )),
                              );
                            },
                          );
                        },
                        child: const Icon(Icons.settings, size: 26, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                // Turn indicator with countdown timer
                if (_currentPlayerId != null &&
                    _getPlayerNameById(_currentPlayerId!) != '...')
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color:
                                _timeLeft <= 60
                                    ? Colors.red.withOpacity(0.9)
                                    : Colors.red.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(6),
                            border:
                                _timeLeft <= 10
                                    ? Border.all(color: Colors.white, width: 2)
                                    : null,
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Stroke Layer
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'TIME LEFT: ',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.42,
                                        fontFamily: 'Fredoka One',
                                        foreground:
                                            Paint()
                                              ..style = PaintingStyle.stroke
                                              ..strokeWidth = 0.65
                                              ..color = const Color.fromRGBO(
                                                71,
                                                59,
                                                59,
                                                0.62,
                                              ),
                                      ),
                                    ),
                                    TextSpan(
                                      text: _formatTime(_timeLeft),
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.54,
                                        fontFamily: 'Fredoka One',
                                        foreground:
                                            Paint()
                                              ..style = PaintingStyle.stroke
                                              ..strokeWidth = 0.8
                                              ..color = Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),

                              // Fill Layer
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'TIME LEFT: ',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.42,
                                        fontFamily: 'Fredoka One',
                                      ),
                                    ),
                                    TextSpan(
                                      text: _formatTime(_timeLeft),
                                      style: TextStyle(
                                        color:
                                            _timeLeft <= 10
                                                ? Colors.yellow
                                                : Color(0xFFFF0000),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: 0.54,
                                        fontFamily: 'Fredoka One',
                                      ),
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                // Player cards positioned at corners
                ...List.generate(4, (index) {
                  final slotData = _playerSlots[index];
                  final positions = [
                    {'bottom': 105.0, 'left': 20.0}, // Blue
                    {'top': 60.0, 'right': 20.0}, // Green
                    {'top': 60.0, 'left': 20.0}, // Bottom left (current user)
                    {'bottom': 105.0, 'right': 20.0}, // Bottom right
                  ];

                  return Positioned(
                    top: positions[index]['top'],
                    left: positions[index]['left'],
                    bottom: positions[index]['bottom'],
                    right: positions[index]['right'],
                    child: PlayerCardWidget(
                      playerName: slotData['name'] as String,
                      playerImage: slotData['image'] as String,
                      isCurrentUser: slotData['isCurrentUser'] as bool,
                      isEmpty: slotData['isEmpty'] as bool,
                      isCurrentTurn: slotData['isCurrentTurn'] as bool,
                      playerColor: _getFlutterColor(
                        slotData['color'] as String?,
                      ),
                      webSocketService: widget.webSocketService,
                    ),
                  );
                }),
              ],
            ),
          ),

          // Countdown overlay with blur effect
          if (isServerCountdownActive && countdownSeconds > 0)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.7),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Large countdown number
                    Container(
                      padding: const EdgeInsets.all(40),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Text(
                        countdownSeconds.toString(),
                        style: const TextStyle(
                          fontSize: 120,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(0, 4),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    // Status message
                    Text(
                      statusMessage,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                        shadows: [
                          Shadow(
                            color: Colors.black54,
                            offset: Offset(0, 2),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

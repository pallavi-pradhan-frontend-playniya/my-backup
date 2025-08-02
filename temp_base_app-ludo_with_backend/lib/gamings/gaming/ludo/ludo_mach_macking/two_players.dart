import 'dart:async';
import 'package:flutter/material.dart';
import '../../data/service/ludo_web_socket_service.dart';

class TwoPlayersMatchMakingScreen extends StatefulWidget {
  final String matchOptionId;
  final num bettingAmount;
  final num winningAmount;
  final int numberOfPlayers;
  final String userName;
  final String userUniqueId;
  final WebSocketService webSocketService;

  const TwoPlayersMatchMakingScreen({
    super.key,
    required this.matchOptionId,
    required this.bettingAmount,
    required this.winningAmount,
    required this.numberOfPlayers,
    required this.userName,
    required this.userUniqueId,
    required this.webSocketService,
  });

  @override
  State<TwoPlayersMatchMakingScreen> createState() =>
      _TwoPlayersMatchMakingScreenState();
}

class _TwoPlayersMatchMakingScreenState extends State<TwoPlayersMatchMakingScreen> {
  final List<String> searchingImages = [
    'assets/match_macking/j.png',
    'assets/match_macking/k.png',
    'assets/match_macking/l.png',
    'assets/match_macking/k.png',
  ];
  int currentIndex = 0;
  StreamSubscription? _webSocketSubscription;
  Timer? _timeoutTimer;
  Timer? _countdownTimer;
  String statusMessage = 'WAITING FOR YOUR OPPONENT';
  String? currentRoomId,mySessionId;

  String? opponentName;
  String? opponentImage;
  bool isOpponentFound = false;
  int countdownSeconds = 5;
  bool isServerCountdownActive = false; // New flag to track server countdown

  List<Map<String, dynamic>> allPlayers = [];

  @override
  void initState() {
    super.initState();
    _startImageLoop();
    _listenToWebSocketMessages();
    _startTimeoutTimer();

    allPlayers.add({
      'name': widget.userName,
      'image': 'assets/match_macking/j.png',
      'id': widget.userUniqueId,
      'isCurrentUser': true,
    });
  }

  @override
  void dispose() {
    _webSocketSubscription?.cancel();
    _timeoutTimer?.cancel();
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startImageLoop() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return false;
      setState(() {
        currentIndex = (currentIndex + 1) % searchingImages.length;
      });
      return true;
    });
  }

  void _startTimeoutTimer() {
    _timeoutTimer = Timer(const Duration(seconds: 45), () {
      if (mounted && !isOpponentFound) {
        _cancelAndGoBack("Matchmaking timeout - no opponent found");
      }
    });
  }

  void _cancelAndGoBack(String reason) {
    widget.webSocketService.cancelMatchmaking(widget.matchOptionId, widget.userUniqueId);

    if (mounted) {
      setState(() { statusMessage = 'MATCHMAKING CANCELLED'; });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(reason), backgroundColor: Colors.red),
      );
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) Navigator.pop(context);
      });
    }
  }

  void _listenToWebSocketMessages() {
    _webSocketSubscription = widget.webSocketService.messages.listen((message) {
      debugPrint("🎮 [MATCHMAKING SCREEN RECEIVED]: $message");

      if (message is! Map<String, dynamic>) return;

      final String type = message['type'] ?? '';
      final dynamic data = message['data'];

      switch (type) {
        case 'state':
          _handleGameState(data);
          break;

        case 'state_update':
          _handleGameState(data);
          break;

        case 'countdown':
        // Handle server-sent countdown
          _handleServerCountdown(data);
          break;

        case 'joined':
          currentRoomId = data['roomId'];
          mySessionId = data['sessionId'];
          if (mounted) setState(() { statusMessage = 'JOINING GAME...'; });
          widget.webSocketService.joinGame(
            userId: widget.userUniqueId,
            userName: widget.userName,
          );
          break;

        case 'opponent_joined':
          if (data != null) {
            _handleOpponentJoined(data);
          }
          break;

        case 'player_joined':
          if (mounted) {
            setState(() { statusMessage = 'JOINED! WAITING FOR OPPONENT...'; });
          }
          break;
      }
    });
  }

  void _handleGameState(dynamic data) {
    if (data == null) return;

    final String gameStatus = data['gameStatus'] ?? '';

    switch (gameStatus) {
      case 'waiting':
      // Game is still waiting for players
        break;

      case 'starting':
        _navigateToLudoHomeScreen();
      // Game is starting - wait for server countdown
        debugPrint("⏳ [GAME STATUS: STARTING] - Waiting for server countdown");
        if (data['players'] != null) {
          _updatePlayersData(data['players']);
        }
        if (mounted) {
          setState(() {
            isOpponentFound = true;
            statusMessage = 'GAME IS STARTING...';
            isServerCountdownActive = true;
          });
        }
        _timeoutTimer?.cancel(); // Cancel timeout as game is starting
        break;

      case 'in-progress':
      // Game has started - navigate to game screen
        debugPrint("🎮 [GAME STATUS: IN-PROGRESS] - Navigating to game");
        if (data['players'] != null) {
          _updatePlayersData(data['players']);
        }
        _navigateToLudoHomeScreen();
        break;
    }
  }

  void _handleServerCountdown(dynamic data) {
    if (data == null || !isServerCountdownActive) return;

    final int count = data['count'] ?? 0;
    debugPrint("⏰ [SERVER COUNTDOWN]: $count");

    if (mounted) {
      setState(() {
        countdownSeconds = count;
        if (count > 0) {
          statusMessage = 'Game starting in $count...';
        } else {
          statusMessage = 'Starting game now!';
          isServerCountdownActive = false;
        }
      });
    }

    if (count == 0) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          _navigateToLudoHomeScreen();
        }
      });
    }
  }

  void _handleOpponentJoined(dynamic opponentData) {
    if (mounted) {
      setState(() {
        opponentName = opponentData['name'] ?? 'Opponent';
        opponentImage = opponentData['image'] ?? 'assets/match_macking/k.png';
        isOpponentFound = true;
        statusMessage = 'OPPONENT FOUND! WAITING TO START...';
      });
    }
  }



  void _updatePlayersData(dynamic playersData) {
    if (playersData is List) {
      List<Map<String, dynamic>> updatedPlayers = [];
      for (var player in playersData) {
        if (player is Map<String, dynamic>) {
          updatedPlayers.add({
            'name': player['name'] ?? 'Player',
            'image': player['image'],
            'id': player['id'],
          });
        }
      }
      if (mounted) {
        setState(() {
          allPlayers = updatedPlayers;
        });
      }
    } else if (playersData is Map<String, dynamic>) {
      // Handle case where players data is a Map (playerId -> playerData)
      List<Map<String, dynamic>> updatedPlayers = [];
      playersData.forEach((playerId, playerData) {
        if (playerData is Map<String, dynamic>) {
          updatedPlayers.add({
            'name': playerData['name'] ?? 'Player',
            'image': playerData['image'],
            'id': playerId,
          });
        }
      });
      if (mounted) {
        setState(() {
          allPlayers = updatedPlayers;
        });
      }
    }
  }

  void _navigateToLudoHomeScreen() {
    debugPrint("🏠 [NAVIGATING TO LUDO HOME SCREEN]");
    debugPrint("👥 [PLAYERS DATA BEING PASSED]: $allPlayers");

    if (allPlayers.isEmpty) {
      debugPrint("Error: Cannot navigate. Player list is empty.");
      _cancelAndGoBack("Error preparing game data.");
      return;
    }

    Navigator.pushReplacementNamed(
      context,
      '/ludo_home',
      arguments: {
        'matchOptionId': widget.matchOptionId,
        'bettingAmount': widget.bettingAmount,
        'winningAmount': widget.winningAmount,
        'numberOfPlayers': widget.numberOfPlayers,
        'userName': widget.userName,
        'userUniqueId': widget.userUniqueId,
        'webSocketService': widget.webSocketService,
        'players': allPlayers,
        'mySessionId':mySessionId,
        'currentRoomId':currentRoomId,
        'gameData': null,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1A2D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            _cancelAndGoBack("User cancelled matchmaking");
          },
        ),
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontFamily: 'LilitaOne',
                      fontSize: 60,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 2,
                      shadows: [
                        Shadow(
                          color: Colors.black26,
                          offset: Offset(0, 8),
                          blurRadius: 10,
                        )
                      ],
                    ),
                    children: const [
                      TextSpan(text: 'L', style: TextStyle(color: Color(0xFF14DCFF))),
                      TextSpan(text: 'U', style: TextStyle(color: Color(0xFFD13333))),
                      TextSpan(text: 'D', style: TextStyle(color: Color(0xFF34E734))),
                      TextSpan(text: 'O', style: TextStyle(color: Color(0xFFFFEA00))),
                    ],
                  ),
                ),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'LifeSavers',
                      fontSize: 40,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                    children: [
                      TextSpan(text: 'M'),
                      TextSpan(text: 'A'),
                      TextSpan(text: 'S'),
                      TextSpan(text: 'T'),
                      TextSpan(text: 'E'),
                      TextSpan(text: 'R'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Online Multiplayer', style: TextStyle(fontSize: 16, color: Colors.white70)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(6),
                          bottomLeft: Radius.circular(6),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text('Entry', style: TextStyle(color: Colors.black)),
                          const SizedBox(height: 4),
                          Text('₹${widget.bettingAmount}',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                        ],
                      ),
                    ),
                    Container(
                      width: 100,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: const BoxDecoration(
                        color: Color(0xFF32636E),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(6),
                          bottomRight: Radius.circular(6),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Text('Win', style: TextStyle(color: Colors.white)),
                          const SizedBox(height: 4),
                          Text('₹${widget.winningAmount}',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        _playerCard('assets/match_macking/j.png', isCurrentUser: true),
                        const SizedBox(height: 8),
                        Text(widget.userName,
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        const Text('You', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                    const Text('VS',
                        style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    Column(
                      children: [
                        isOpponentFound
                            ? _playerCard(opponentImage ?? 'assets/match_macking/k.png', isOpponent: true)
                            : _animatedSearchingCard(),
                        const SizedBox(height: 8),
                        Text(
                          isOpponentFound ? (opponentName ?? 'Opponent') : 'Searching...',
                          style: TextStyle(
                            color: isOpponentFound ? Colors.white : Colors.white70,
                            fontWeight: isOpponentFound ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                        Text(isOpponentFound ? 'Opponent' : '',
                            style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Countdown overlay with blur effect
          if (isServerCountdownActive && countdownSeconds > 0)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.7), // Dark overlay for blur effect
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

  Widget _playerCard(String imagePath, {bool isCurrentUser = false, bool isOpponent = false}) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        border: Border.all(
          color: isCurrentUser
              ? Colors.greenAccent.withOpacity(0.8)
              : isOpponent
              ? Colors.redAccent.withOpacity(0.8)
              : Colors.cyanAccent.withOpacity(0.5),
          width: isCurrentUser || isOpponent ? 3 : 1,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: isCurrentUser || isOpponent
            ? [
          BoxShadow(
            color: (isCurrentUser ? Colors.greenAccent : Colors.redAccent).withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 2,
          )
        ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(imagePath, fit: BoxFit.cover),
      ),
    );
  }

  Widget _animatedSearchingCard() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: Container(
        key: ValueKey(currentIndex),
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.cyanAccent.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(searchingImages[currentIndex], fit: BoxFit.cover),
        ),
      ),
    );
  }
}

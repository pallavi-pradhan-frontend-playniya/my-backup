

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/service/block_puzzle_web_socket_service.dart';
import '../game/block_puzzle_tetris_screen.dart';
import 'countdown_screen.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

class TetrisblockPuzzlematchmakingScreen extends StatefulWidget {
  const TetrisblockPuzzlematchmakingScreen({super.key});

  @override
  State<TetrisblockPuzzlematchmakingScreen> createState() => _TetrisblockPuzzlematchmakingScreenState();
}

class _TetrisblockPuzzlematchmakingScreenState extends State<TetrisblockPuzzlematchmakingScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _searchingAnimation;
  StreamSubscription? _webSocketSubscription;
  String matchMakingDescription = 'WAITING FOR YOUR OPPONENT';
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  final List<String> _searchingProfiles = [
    'assets/Images/pro2.png',
    'assets/Images/pro3.png',
    'assets/Images/pro1.png',
    'assets/Images/pro2.png',
  ];
  int _currentProfileIndex = 0;
  int _cyclesCompleted = 0;

  // Match Data Variables from SharedPreferences
  String? matchOptionIdFromPrefs;
  int? bettingAmount;
  int? winningAmount;
  int? numberOfPlayers;
  int? minimumPlayers;
  String? matchType;
  String? gameId;
  int? activeRoomCount;
  String? userName;
  String? userUniqueId;
  bool? useBonusFromPrefs;
  String? gameName;
  String opponent = "Searching...";

  // Flag to track if SharedPreferences data is loaded
  bool isDataLoaded = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadMatchDataFromPrefs();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    Future.delayed(const Duration(milliseconds: 900), () {
      _slideController.forward();
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _searchingAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.addListener(() {
      if (_controller.status == AnimationStatus.completed) {
        setState(() {
          _currentProfileIndex =
              (_currentProfileIndex + 1) % _searchingProfiles.length;
        });
        _controller.reset();
        _controller.forward();
      }
    });

    _controller.forward();
  }

  Future<void> _loadMatchDataFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      matchOptionIdFromPrefs = prefs.getString('currentMatchOptionId');
      bettingAmount = prefs.getInt('currentBettingAmount');
      winningAmount = prefs.getInt('currentWinningAmount');
      numberOfPlayers = prefs.getInt('currentNumberOfPlayers');
      minimumPlayers = prefs.getInt('currentMinimumPlayers');
      matchType = prefs.getString('currentMatchType');
      gameId = prefs.getString('currentGameId');
      activeRoomCount = prefs.getInt('currentActiveRoomCount');
      userName = prefs.getString('currentUserName');
      userUniqueId = prefs.getString('currentUserUniqueId');
      useBonusFromPrefs = prefs.getBool('currentUseBonus');
      gameName = prefs.getString('currentGameName');

      isDataLoaded = true;
    });

    print("❤️ Match Option ID: $matchOptionIdFromPrefs");
    print("❤️ Betting Amount: ₹$bettingAmount");
    print("❤️ Winning Amount: ₹$winningAmount");
    print("❤️ Number of Players: $numberOfPlayers");
    print("❤️ Minimum Players: $minimumPlayers");
    print("❤️ Match Type: $matchType");
    print("❤️ Game ID: $gameId");
    print("❤️ Active Room Count: $activeRoomCount");
    print("❤️ User Name: $userName");
    print("❤️ User Unique ID: $userUniqueId");
    print("❤️ Use Bonus: $useBonusFromPrefs");
    print("❤️ Game Name: $gameName");

    // Start matchmaking after data is loaded
    if (isDataLoaded) {
      startMatchMaking();
      _listenToGameUpdates();
    }
  }

  void startMatchMaking() async {
    if (!isDataLoaded || userUniqueId == null || matchOptionIdFromPrefs == null || gameName == null) {
      print("❌ Cannot start matchmaking: Required data not loaded");
      return;
    }

    await WebSocketService.instance.connect();
    WebSocketService.instance.joinMatch(
        uniqueId: userUniqueId!,
        matchOptionId: matchOptionIdFromPrefs!,
        userName: gameName!
    );
  }

  void _listenToGameUpdates() {
    if (!isDataLoaded || userUniqueId == null || matchOptionIdFromPrefs == null || useBonusFromPrefs == null) {
      print("❌ Cannot listen to game updates: Required data not loaded");
      return;
    }

    _webSocketSubscription = WebSocketService.instance.messages.listen((message) {
      String type = message['type'];
      if (type == 'joined') {
        WebSocketService.instance.joinGame(
          uniqueId: userUniqueId!,
          matchOptionId: matchOptionIdFromPrefs!,
          useBonus: useBonusFromPrefs!,
        );
      }
      if (type == 'both-player-join') {
        _handleStartGame(message['data']);
      }
    });
  }

  void _handleStartGame(data) {
    if (userUniqueId == null || matchOptionIdFromPrefs == null || useBonusFromPrefs == null) {
      print("❌ Cannot handle start game: Required data not loaded");
      return;
    }

    for (var player in data['players'].values) {
      if (player['uniqueId'] != userUniqueId) {
        setState(() {
          opponent = player['name'] ?? "Opponent";
          matchMakingDescription = 'Opponent found!';
        });
      }
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => BlockPuzzleGameScreen(
          matchOptionId: matchOptionIdFromPrefs!,
          userUniqueId: userUniqueId!,
          useBonus: useBonusFromPrefs!,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _slideController.dispose();
    _webSocketSubscription?.cancel();
    super.dispose();
  }

  Color _getTetrisColor(int index) {
    switch (index) {
      case 0: return AppColors.tetrisred;
      case 1: return AppColors.tetrisyellow2;
      case 2: return AppColors.tetrisblue;
      case 3: return AppColors.tetrisyellow2;
      case 4: return AppColors.tetrisgreen;
      case 5: return AppColors.tetrisred;
      default: return AppColors.whiteColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show loading screen if data is not loaded yet
    if (!isDataLoaded) {
      return Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset('assets/Images/blockpuzzletetris.png', fit: BoxFit.cover),
            ),
            const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
          ],
        ),
      );
    }

    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    final tetris = "TETRIS";
    final int letterCount = tetris.length;
    const double fontSize = 82;
    final double letterWidth = fontSize * 0.7;
    final double gap = width * 0.01;
    final double totalWordWidth = letterCount * letterWidth + (letterCount - 1) * gap;
    final double startLeft = (width - totalWordWidth) / 2;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/Images/blockpuzzletetris.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: Center(
              child: Column(
                children: [
                  SizedBox(
                    height: height * 0.25,
                    child: Stack(
                      children: List.generate(letterCount, (i) {
                        double top = height * (0.009 + i * 0.025);
                        double left = startLeft + i * (letterWidth + gap);
                        if (i >= 4) left += 20;
                        return Positioned(
                          top: top,
                          left: left,
                          child: Stack(
                            children: [
                              Text(tetris[i],
                                style: GoogleFonts.slackey(
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.w400,
                                  foreground: Paint()
                                    ..style = PaintingStyle.stroke
                                    ..strokeWidth = 4
                                    ..color = AppColors.whiteColor,
                                  shadows: [Shadow(blurRadius: 18, color: AppColors.whiteColor.withOpacity(0.5))],
                                ),
                              ),
                              Text(tetris[i],
                                style: GoogleFonts.slackey(
                                  fontSize: fontSize,
                                  fontWeight: FontWeight.w400,
                                  color: _getTetrisColor(i),
                                  shadows: [Shadow(blurRadius: 15, color: AppColors.whiteColor.withOpacity(0.5))],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                  Expanded(
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        children: [
                          SizedBox(height: height * 0.025),
                          Text('online_multiPlayer'.tr(),
                              style: TextStyle(color: AppColors.whiteColor, fontSize: 20, fontWeight: FontWeight.w500)),
                          SizedBox(height: height * 0.03),
                          Container(
                            width: 200,
                            height: 50,
                            decoration: BoxDecoration(
                              color: AppColors.background.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.whiteColor, width: 2),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      color: AppColors.buttonColor,
                                      borderRadius: BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
                                    ),
                                    alignment: Alignment.center,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text("entry".tr(), style: TextStyle(color: AppColors.whiteColor)),
                                        Text('₹${bettingAmount ?? '--'}', style: TextStyle(color: AppColors.whiteColor)),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(height: 48, width: 2, color: AppColors.whiteColor),
                                Expanded(
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      color: AppColors.yellow,
                                      borderRadius: BorderRadius.only(topRight: Radius.circular(8), bottomRight: Radius.circular(8)),
                                    ),
                                    alignment: Alignment.center,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text("win".tr(), style: TextStyle(color: AppColors.background)),
                                        Text('₹${winningAmount ?? '--'}', style: TextStyle(color: AppColors.background)),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: height * 0.08),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              playerCard(userName ?? "PlayerXD1234", height),
                              AnimatedBuilder(
                                animation: _searchingAnimation,
                                builder: (context, child) => animatedPlayerCard(height),
                              ),
                            ],
                          ),
                          const Spacer(),

                          Padding(
                            padding: EdgeInsets.only(bottom: 50),
                            child: Text(
                              matchMakingDescription.tr(),
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.whiteColor),
                            ),
                          ),
                        ],
                      ),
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

  Widget playerCard(String name, double height) {
    return Column(
      children: [
        Container(
          height: height * 0.18,
          width: height * 0.18,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: Image.asset('assets/Images/pro1.png', fit: BoxFit.cover),
        ),
        const SizedBox(height: 8),
        Text(name, style: TextStyle(color: AppColors.whiteColor, fontSize: 14)),
      ],
    );
  }

  Widget animatedPlayerCard(double height) {
    return Column(
      children: [
        Container(
          height: height * 0.18,
          width: height * 0.18,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: Stack(
            children: [
              Opacity(opacity: 1.0 - _searchingAnimation.value, child: Image.asset('assets/Images/pro1.png', fit: BoxFit.cover)),
              Opacity(opacity: _searchingAnimation.value, child: Image.asset(_searchingProfiles[_currentProfileIndex], fit: BoxFit.cover)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(opponent.tr(), style: TextStyle(color: AppColors.whiteColor, fontSize: 14)),
      ],
    );
  }
}
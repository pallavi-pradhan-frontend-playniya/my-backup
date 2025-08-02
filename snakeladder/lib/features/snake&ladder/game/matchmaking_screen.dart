import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';
import '../../../../../core/theme/app_background_color.dart';
import '../../../../../core/theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MatchmakingScreen(),
    );
  }
}

class MatchmakingScreen extends StatefulWidget {
  const MatchmakingScreen({super.key});

  @override
  State<MatchmakingScreen> createState() => _MatchmakingScreenState();
}

class _MatchmakingScreenState extends State<MatchmakingScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _searchingAnimation;
  late AnimationController _sizeController;
  late Animation<double> _sizeAnimation;
  late AnimationController _countdownController;
  late Animation<double> _countdownAnimation;

  StreamSubscription? _webSocketSubscription;
  String matchMakingDescription = 'Waiting_for_your_opponent'
  //'Waiting_for_your_opponent'.tr()
  ;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  bool isOpponentFound = false;

  final List<String> _searchingProfiles = [
    'assets/Images/pro1.png',
    'assets/Images/pro2.png',
    'assets/Images/pro3.png',
  ];
  int _currentProfileIndex = 0;
  int _cyclesCompleted = 0;

  // ! data
  String uniqueId = "1749548110768";
  String matchOptionId = "68525b688ef9800405539081";
  bool useBonus = true;
  String opponent = "Searching"
  // "Searching".tr()
  ;

  @override
  void initState() {
    super.initState();
    // startMatchMaking();
    // _listenToGameUpdates();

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

    // Profile cycling animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _searchingAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);

    // Size animation for opponent found - starts from 0.6 (smaller) to 1.0 (equal to first player)
    _sizeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _sizeAnimation = Tween<double>(begin: 0.80, end: 1.0).animate(
      CurvedAnimation(parent: _sizeController, curve: Curves.easeInOut),
    );

    // Countdown animation
    _countdownController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _countdownAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _countdownController, curve: Curves.easeInOut),
    );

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

  // void startMatchMaking() async {
  //   await WebSocketService.instance.connect();
  //   WebSocketService.instance.joinMatch(uniqueId: uniqueId);
  // }
  //
  // void _listenToGameUpdates() {
  //   _webSocketSubscription = WebSocketService.instance.messages.listen((
  //       message,
  //       ) {
  //     String type = message['type'];
  //     if (type == 'joined') {
  //       print("🔴 joined game");
  //       WebSocketService.instance.joinGame(
  //         uniqueId: uniqueId,
  //         matchOptionId: matchOptionId,
  //         useBonus: useBonus,
  //       );
  //     }
  //
  //     if (type == 'both-player-join') {
  //       _handleStartGame(message['data']);
  //     }
  //   });
  // }

  void _handleStartGame(data) {
    print("🔴 both-player-join, players: ${data['players']}");

    for (var player in data['players'].values) {
      print('🔴 player: $player');
      if (player['uniqueId'] != uniqueId) {
        print("🔴 inside player object");
        setState(() {
          opponent = player['name'] ?? "Opponent";

          isOpponentFound = true;
        });

        // Stop profile cycling
        _controller.stop();

        // Start size animation (from 0.6 to 1.0)
        _sizeController.forward();

        // Start countdown after size animation
        Future.delayed(const Duration(milliseconds: 800), () {
          //_navigateToGame();
        });
      }
    }
  }

  // void _navigateToGame() {
  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(
  //       builder:
  //           (context) =>
  //               //     BlockPuzzleGameScreen(
  //               //   matchOptionId: "68525b688ef9800405539081",
  //               //   userUniqueId: uniqueId,
  //               //   useBonus: false,
  //               // ),
  //           GameScreen()
  //     ),
  //   );
  // }

  @override
  void dispose() {
    _controller.dispose();
    _slideController.dispose();
    _sizeController.dispose();
    _countdownController.dispose();
    _webSocketSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          SafeArea(
            child: Center(
              child: Column(
                children: [
                  SizedBox(height: 10),
                  SizedBox(
                    height: height * 0.25,
                    child: Stack(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.3,
                          width: MediaQuery.of(context).size.width / 2.1,

                          /// width: double.infinity,
                          child: SvgPicture.asset(
                            "assets/Images/snaketitle.svg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        children: [
                          SizedBox(height: height * 0.025),
                          Stack(
                            children: [
                              ShaderMask(
                                shaderCallback:
                                    (bounds) => const LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: [
                                        AppColors.buttonColor,
                                        Color(0xffFFCC00),
                                      ],
                                    ).createShader(bounds),
                                child: Text(
                                  "online_multiPlayer",
                                  //"online_multiPlayer".tr()
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: 'Poppins',
                                    foreground:
                                        Paint()
                                          ..style = PaintingStyle.stroke
                                          ..strokeWidth = 4
                                          ..color = AppColors.whiteColor,
                                  ),
                                ),
                              ),
                              Text(
                                "online_multiPlayer",
                                //"online_multiPlayer".tr()
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.whiteColor,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: height * 0.03),
                          Container(
                            width: MediaQuery.of(context).size.width / 1.3,
                            height: 60,
                            decoration: BoxDecoration(
                              color: AppColors.background.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppColors.whiteColor,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.yellow.withOpacity(0.6),
                                  blurRadius: 7,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 0),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      color: AppColors.buttonColor,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        bottomLeft: Radius.circular(8),
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "entry",
                                          // "entry".tr()
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.whiteColor,
                                          ),
                                        ),
                                        Text(
                                          '₹10',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.whiteColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 60,
                                  width: 2,
                                  color: AppColors.whiteColor,
                                ),
                                Expanded(
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      color: AppColors.yellow,
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(8),
                                        bottomRight: Radius.circular(8),
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "win",
                                          //"win".tr()
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.whiteColor,
                                          ),
                                        ),
                                        Text(
                                          '₹18',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.whiteColor,
                                          ),
                                        ),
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
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              playerCard("PlayerXD1234", height),
                              AnimatedBuilder(
                                animation: _sizeAnimation,
                                builder: (context, child) {
                                  return animatedPlayerCard(height);
                                },
                              ),
                            ],
                          ),
                          const Spacer(),
                          Padding(
                            padding: EdgeInsets.only(bottom: 50),
                            child: Text(
                              matchMakingDescription,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.whiteColor,
                              ),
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
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset('assets/Images/pro1.png', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget animatedPlayerCard(double height) {
    double baseCardSize = height * 0.18;
    double cardSize;

    if (isOpponentFound) {
      // When opponent is found, animate from 0.6 to 1.0 (equal to first player)
      cardSize = baseCardSize * _sizeAnimation.value;
    } else {
      // While searching, keep it smaller (0.7 of original size)
      cardSize = baseCardSize * 0.80;
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: cardSize,
          width: cardSize,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              _searchingProfiles[_currentProfileIndex],
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          isOpponentFound ? opponent : opponent,
          //opponent.tr()
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: isOpponentFound ? 18 : 14,
            fontWeight: isOpponentFound ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

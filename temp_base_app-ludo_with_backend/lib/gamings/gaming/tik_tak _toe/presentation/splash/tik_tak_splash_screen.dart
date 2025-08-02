import 'dart:async';
import 'package:flutter/material.dart';
import 'package:playniya_app/gamings/gaming/tik_tak%20_toe/presentation/splash/match_making_widget.dart';
import 'package:playniya_app/gamings/gaming/tik_tak%20_toe/presentation/splash/tik_tak%20_toe_grid.dart';
import 'package:playniya_app/gamings/gaming/tik_tak%20_toe/presentation/splash/tik_tak_counter_screen.dart';
import '../../../../../core/theme/app_background_color.dart';
import '../../../../../core/theme/background_effect.dart';

import '../../../../../routes/app_routes.dart';
import '../../../data/service/tik_tak_toe_web_socket_service.dart';


void main() {
  runApp(TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MatchMakingPage(),
    );
  }
}

class MatchMakingPage extends StatefulWidget {
  @override
  State<MatchMakingPage> createState() => _MatchMakingPageState();
}

class _MatchMakingPageState extends State<MatchMakingPage>
    with TickerProviderStateMixin {
  late AnimationController _colorController;
  late Animation<Color?> _colorAnimation;
  StreamSubscription? _webSocketSubscription;
  double _gridScale = 1.0;
  late AnimationController _gridSlideController;
  late Animation<Offset> _gridSlideAnimation;
  late AnimationController _matchmakingSlideController;
  late Animation<Offset> _matchmakingSlideAnimation;
  String mySessionId = "";
  final WebSocketService _webSocketService = WebSocketService();
  bool _moveGridToTop = false;
  bool _showProfile = false;


  bool _showGameScreen = true;

  @override
  void initState() {
    super.initState();

    _colorController = AnimationController(
      duration: Duration(seconds: 6),
      vsync: this,
    );

    _colorAnimation = TweenSequence<Color?>([
      TweenSequenceItem(
        tween: ColorTween(begin: Color(0xFFFF6B6B), end: Color(0xFF4ECDC4)),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Color(0xFF4ECDC4), end: Color(0xFFFFEB3B)),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Color(0xFFFFEB3B), end: Color(0xFFFF6B6B)),
        weight: 1,
      ),
    ]).animate(_colorController);

    // Grid slide animation - center to top
    _gridSlideController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _gridSlideAnimation = Tween<Offset>(
      begin: Offset(0, 0), // Center position
      end: Offset(0, -0.5), // Move to top
    ).animate(
      CurvedAnimation(parent: _gridSlideController, curve: Curves.easeInOut),
    );

    // Matchmaking slide animation - bottom to visible
    _matchmakingSlideController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _matchmakingSlideAnimation = Tween<Offset>(
      begin: Offset(0, 1), // Start from bottom (hidden)
      end: Offset(0, 0), // Move to visible position
    ).animate(
      CurvedAnimation(parent: _matchmakingSlideController, curve: Curves.easeInOut),
    );

    // 🔄 Background swap after 1.5 seconds (halfway through animation)
    Timer(Duration(milliseconds: 1500), () {
      setState(() {
        _showGameScreen = false; // Switch from GameScreen to BackgroundColor
      });
    });

    // Start main animation sequence after 3 seconds
    Timer(Duration(seconds: 3), () {
      _colorController.repeat(reverse: true);

      // Scale down grid and move to top
      setState(() {
        _gridScale = 0.7; // Make grid smaller
        _moveGridToTop = true;
      });

      // Start grid slide animation
      _gridSlideController.forward();

      // After grid moves to top, show matchmaking screen
      Timer(Duration(milliseconds: 800), () {
        setState(() {
          _showProfile = true;
        });
        _matchmakingSlideController.forward();
      });
    });
    MatchMaking();
    // Navigate to countdown after 10 seconds
    // Timer(const Duration(seconds: 10), () {
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(builder: (context) => CountdownOverlay(webSocketService: _webSocketService, mySessionId:mySessionId)),
    //   );
    // });
  }

  Future<void> MatchMaking() async {
    bool wsConnected = await _webSocketService.connect();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    if (!wsConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Could not connect to matchmaking server. Please try again."
              // .tr()
          ))
      );
      return;
    }else{
      print("Connection Succssfully done");
      _listenToGameUpdates();
      _webSocketService.joinMatch(matchOptionId: "684bf9e16f5197dae4e38715", userId: "1749703909450", userName: "userName");
    }

  }

  void _listenToGameUpdates() {
    _webSocketSubscription = _webSocketService.messages.listen((message) {
      // if (true) {
      //   print("🎲 [TicTacToe Received]: $message");
      // }

      if (message is Map<String, dynamic>) {
        // Handle different message types
        print(message['type']);
        switch (message['type']) {
          case 'joined':
            if(message["data"]["sessionId"]!=null){
              mySessionId = message["data"]["sessionId"];
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => CountdownOverlay(webSocketService: _webSocketService,mySessionId:mySessionId)),
              );
            }else{
              print("Unable to join match");
            }
          case 'countdown':
          // Handle server-sent countdown
            print(message['data']);
            break;

          case 'current_status':
          //Reciving current status and passing to update board
            print(message['data']);

          case 'state_update':
            print(message['data']);

          case 'state':
            print(message['data']);

        }
      }
    });
  }

  @override
  void dispose() {
    _colorController.dispose();
    _gridSlideController.dispose();
    _matchmakingSlideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔄 Background changes at half animation time (1.5 seconds)
          _showGameScreen ? GameScreen() : BackgroundColor(),

          // OX Background Effect


          // General Background Effect
          BackgroundEffect(),

          // Animated Grid
          AnimatedBuilder(
            animation: _gridSlideAnimation,
            builder: (context, child) {
              return Align(
                alignment: Alignment.center,
                child: FractionalTranslation(
                  translation: _moveGridToTop ? _gridSlideAnimation.value : Offset.zero,
                  child: AnimatedScale(
                    scale: _gridScale,
                    duration: Duration(milliseconds: 800),
                    curve: Curves.easeInOut,
                    child: TicTacToeGrid(colorAnimation: _colorAnimation),
                  ),
                ),
              );
            },
          ),

          // Matchmaking Profile Widget (slides from bottom)
          if (_showProfile)
            AnimatedBuilder(
              animation: _matchmakingSlideAnimation,
              builder: (context, child) {
                return Align(
                  alignment: Alignment.bottomCenter,
                  child: FractionalTranslation(
                    translation: _matchmakingSlideAnimation.value,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 40.0),
                      child: ProfileWidget(),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
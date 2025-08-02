import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../data/service/tik_tak_toe_web_socket_service.dart';
import '../game_screen/game_page_sec.dart';

class CountdownOverlay extends StatefulWidget {
  final WebSocketService webSocketService;
  final String mySessionId;
  const CountdownOverlay({super.key, required this.webSocketService, required this.mySessionId});
  @override
  State<CountdownOverlay> createState() => _CountdownOverlayState();
}

class _CountdownOverlayState extends State<CountdownOverlay>
    with TickerProviderStateMixin {
  int _count = 3;
  double _fontSize = 120;
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _sizeAnimation = Tween<double>(begin: 120, end: 70).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _showAndShrink();
  }

  void _showAndShrink() async {
    // Show big number
    setState(() {
      _fontSize = 120;
    });

    // Wait 600ms, then shrink
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    _controller.forward();

    // Wait for shrink animation
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;

    _controller.reset();
    if (_count > 1) {
      setState(() {
        _count--;
      });
      _showAndShrink();
    } else {
      // Wait a bit before navigating after 1
      await Future.delayed(const Duration(milliseconds: 400));
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => TikGameScreen(webSocketService: widget.webSocketService, mySessionId: widget.mySessionId)),
      );
    }
  }

  Color _getNumberColor() {
    if (_count == 3) return AppColors.red;
    if (_count == 2) return AppColors.buttonColor;
    if (_count == 1) return AppColors.tetrisyellow;
    return Colors.transparent;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Dummy board background
          Center(
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  color: Colors.black.withOpacity(0.4),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                    ),
                    itemCount: 9,
                    itemBuilder: (context, index) {
                      String symbol = (index == 0 || index == 4 || index == 8)
                          ? 'X'
                          : (index == 1 || index == 3)
                          ? 'O'
                          : '';
                      return Center(
                        child: Text(
                          symbol,
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: symbol == 'X'
                                ? Colors.redAccent.withOpacity(0.5)
                                : symbol == 'O'
                                ? Colors.yellowAccent.withOpacity(0.5)
                                : Colors.transparent,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          // Blur effect
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),
          // Centered animated countdown number
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                double size = _sizeAnimation.value;
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outline
                    Text(
                      '$_count',
                      style: GoogleFonts.slackey(
                        fontSize: size,
                        fontWeight: FontWeight.w900,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 6
                          ..color = AppColors.whiteColor,
                      ),
                    ),
                    // Fill
                    Text(
                      '$_count',
                      style: GoogleFonts.slackey(
                        fontSize: size,
                        fontWeight: FontWeight.w900,
                        color: _getNumberColor(),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


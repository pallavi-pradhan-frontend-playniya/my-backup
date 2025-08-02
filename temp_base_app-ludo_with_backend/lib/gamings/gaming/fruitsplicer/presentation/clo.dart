import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.dark,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  int yourScore = 250;
  int opponentScore = 150;
  int lives = 2;

  late AnimationController _controller;
  List<FruitData> fruits = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    )..repeat();

    // Initialize with some fruits
    _initFruits();
  }

  void _initFruits() {
    fruits = [
      FruitData('🍍', const Offset(0.2, 0.4), 1.5),
      FruitData('🍊', const Offset(0.3, 0.5), 1.0),
      FruitData('🍊', const Offset(0.4, 0.5), 1.0),
      FruitData('🥝', const Offset(0.15, 0.75), 1.0),
      FruitData('🍎', const Offset(0.7, 0.65), 1.0),
      FruitData('🍌', const Offset(0.5, 0.7), 1.5),
      FruitData('🍎', const Offset(0.85, 0.8), 1.0),
      FruitData('🥝', const Offset(0.15, 0.9), 1.0),
      FruitData('🍓', const Offset(0.85, 0.95), 0.8),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2133),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              children: [
                // Score panel
                Positioned(
                  top: 10,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'YOUR SCORE: $yourScore',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'PLAYERXD123: $opponentScore',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          for (int i = 0; i < 3; i++)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              child: Icon(
                                i < lives ? Icons.close : Icons.close,
                                color: i < lives ? Colors.red : Colors.cyan.withOpacity(0.5),
                                size: 24,
                              ),
                            ),
                          const SizedBox(width: 15),
                          const Icon(Icons.volume_up, color: Colors.white, size: 22),
                          const SizedBox(width: 10),
                          const Icon(Icons.settings, color: Colors.white, size: 22),
                        ],
                      ),
                    ],
                  ),
                ),

                // Fruits
                ...fruits.map((fruit) => Positioned(
                  left: MediaQuery.of(context).size.width * fruit.position.dx,
                  top: MediaQuery.of(context).size.height * fruit.position.dy,
                  child: Text(
                    fruit.emoji,
                    style: TextStyle(
                      fontSize: 32 * fruit.scale,
                    ),
                  ),
                )).toList(),

                // Slash effect
                CustomPaint(
                  size: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
                  painter: SlashPainter(_controller.value),
                ),

                // Bomb
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.45,
                  top: MediaQuery.of(context).size.height * 0.48,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.close,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                  ),
                ),

                // Glow effect around bomb
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.43,
                  top: MediaQuery.of(context).size.height * 0.45,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.yellow.withOpacity(0.6),
                          blurRadius: 15,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),
                ),

                // Splash effects
                Positioned(
                  left: MediaQuery.of(context).size.width * 0.3,
                  top: MediaQuery.of(context).size.height * 0.55,
                  child: Container(
                    width: 80,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                Positioned(
                  left: MediaQuery.of(context).size.width * 0.15,
                  top: MediaQuery.of(context).size.height * 0.7,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),

                Positioned(
                  left: MediaQuery.of(context).size.width * 0.7,
                  top: MediaQuery.of(context).size.height * 0.6,
                  child: Container(
                    width: 70,
                    height: 90,
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(35),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class SlashPainter extends CustomPainter {
  final double animationValue;

  SlashPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);

    final startPoint = Offset(size.width * 0.1, size.height * 0.3);
    final endPoint = Offset(size.width * 0.5, size.height * 0.55);

    canvas.drawLine(startPoint, endPoint, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class FruitData {
  final String emoji;
  final Offset position;
  final double scale;

  FruitData(this.emoji, this.position, this.scale);
}
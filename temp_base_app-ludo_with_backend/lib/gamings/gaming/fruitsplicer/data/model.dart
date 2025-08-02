// main.dart
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

void main() {
  runApp(const FruitNinjaApp());
}

class FruitNinjaApp extends StatelessWidget {
  const FruitNinjaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FruitGameScreen(),
    );
  }
}

class FruitGameScreen extends StatefulWidget {
  const FruitGameScreen({super.key});
  @override
  State<FruitGameScreen> createState() => _FruitGameScreenState();
}

class _FruitGameScreenState extends State<FruitGameScreen>
    with SingleTickerProviderStateMixin {
  final List<Fruit> fruits = [];
  int score = 0;
  int opponentScore = 150;
  int lives = 3;
  Duration gameDuration = const Duration(minutes: 2);
  late Timer gameTimer;
  late Ticker ticker;
  final Random random = Random();
  Offset? swipePosition;

  final List<String> fruitImages = [
    'assets/Images/apple.png',
    'assets/Images/banana.png',
    'assets/Images/onange.png',
    'assets/Images/pineapple.png',


  ];
  final List<String> slicedImages = [
    'assets/Images/apple_sliced.png',
    'assets/Images/banana_sliced.png',
    'assets/Images/onange_sliced.png',
    'assets/Images/pineapple_sliced.png',
    'assets/Images/strawberry_sliced.png',
  ];

  @override
  void initState() {
    super.initState();
    startGame();
    ticker = Ticker(updateFruitPositions)..start();
    Timer.periodic(const Duration(seconds: 1), (_) => spawnFruit());
  }

  @override
  void dispose() {
    ticker.dispose();
    gameTimer.cancel();
    super.dispose();
  }

  void startGame() {
    gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        gameDuration -= const Duration(seconds: 1);
        if (gameDuration.inSeconds <= 0 || lives <= 0) {
          timer.cancel();
          showGameOver();
        }
      });
    });
  }

  void spawnFruit() {
    final screenSize = MediaQuery.of(context).size;
    double startX = random.nextDouble() * (screenSize.width - 80);
    String imagePath = fruitImages[random.nextInt(fruitImages.length)];
    fruits.add(Fruit(
      imagePath: imagePath,
      position: Offset(startX, screenSize.height),
      speed: 4 + random.nextDouble() * 3,
    ));
  }

  void updateFruitPositions(Duration _) {
    final screenHeight = MediaQuery.of(context).size.height;
    setState(() {
      for (final fruit in fruits) {
        if (fruit.isSliced || fruit.falling) {
          fruit.position = fruit.position.translate(0, fruit.speed);
        } else {
          fruit.position = fruit.position.translate(0, -fruit.speed);
          if (fruit.position.dy < screenHeight * 0.25) {
            fruit.falling = true;
          }
        }
      }

      fruits.removeWhere((fruit) {
        if (fruit.position.dy > screenHeight + 100) {
          if (!fruit.isSliced) lives--;
          return true;
        }
        return false;
      });
    });
  }

  void checkFruitSlice(Offset touchPosition) {
    for (final fruit in fruits) {
      final rect = Rect.fromLTWH(fruit.position.dx, fruit.position.dy, 80, 80);
      if (rect.contains(touchPosition) && !fruit.isSliced) {
        fruit.isSliced = true;
        fruit.falling = true;
        int index = fruitImages.indexOf(fruit.imagePath);
        fruit.imagePath = slicedImages[index];
        score += 10;
      }
    }
  }

  void showGameOver() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Game Over'),
        content: Text('Your Score: $score'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  Widget buildTopBar() {
    return Positioned(
      top: 30,
      left: 20,
      right: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              scoreText('YOUR SCORE:', score, Colors.orange),
              scoreText('PLAYERXD123:', opponentScore, Colors.yellow),
            ],
          ),
          Row(
            children: [
              for (int i = 0; i < 3; i++)
                Icon(
                  Icons.close,
                  size: 30,
                  color: i < lives ? Colors.red : Colors.blueGrey,
                ),
              const SizedBox(width: 10),
              const Icon(Icons.volume_off, color: Colors.white, size: 26),
              const SizedBox(width: 10),
              const Icon(Icons.settings, color: Colors.white, size: 26),
            ],
          )
        ],
      ),
    );
  }

  Widget scoreText(String label, int value, Color color) {
    return Text(
      '$label $value',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: color,
        shadows: const [Shadow(blurRadius: 4, color: Colors.black)],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: GestureDetector(
        onPanUpdate: (details) {
          setState(() => swipePosition = details.localPosition);
          checkFruitSlice(details.localPosition);
        },
        child: Stack(
          children: [
            ...fruits.map((fruit) => Positioned(
              left: fruit.position.dx,
              top: fruit.position.dy,
              child: SizedBox(
                width: 180,
                height: 180,
                child: Image.asset(fruit.imagePath),
              ),
            )),
            if (swipePosition != null)
              Positioned(
                left: swipePosition!.dx - 25,
                top: swipePosition!.dy - 25,
                child: Image.asset(
                  'assets/Images/slice_effect.png', // Add this asset
                  width: 150,
                  height: 150,
                ),
              ),
            buildTopBar(),
          ],
        ),
      ),
    );
  }
}

class Fruit {
  String imagePath;
  Offset position;
  double speed;
  bool isSliced;
  bool falling;

  Fruit({
    required this.imagePath,
    required this.position,
    required this.speed,
    this.isSliced = false,
    this.falling = false,
  });
}

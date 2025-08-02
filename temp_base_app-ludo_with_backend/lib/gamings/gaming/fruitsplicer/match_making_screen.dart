// import 'package:flutter/material.dart';
// import 'dart:async';
// import 'dart:math';
//
// void main() {
//   runApp(
//     MaterialApp(debugShowCheckedModeBanner: false, home: FruitNinjaGame()),
//   );
// }
//
// class FruitNinjaGame extends StatefulWidget {
//   @override
//   State<FruitNinjaGame> createState() => _FruitNinjaGameState();
// }
//
// class _FruitNinjaGameState extends State<FruitNinjaGame> {
//   List<FruitData> fruits = [];
//   List<SplashData> splashes = [];
//   int lives = 3;
//   int score = 0;
//   int gameTime = 60;
//   late Timer gameTimer;
//   late Timer fruitSpawner;
//
//   @override
//   void initState() {
//     super.initState();
//     startGame();
//   }
//
//   void startGame() {
//     gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
//       if (gameTime > 0) {
//         setState(() => gameTime--);
//       } else {
//         endGame();
//       }
//     });
//
//     fruitSpawner = Timer.periodic(Duration(milliseconds: 1500), (_) {
//       if (gameTime == 0) return;
//
//       final rnd = Random();
//       final screenWidth = MediaQuery.of(context).size.width;
//       double x = rnd.nextDouble() * (screenWidth - 100);
//       int type = rnd.nextInt(6);
//
//       fruits.add(FruitData(x: x, type: type));
//     });
//
//     Timer.periodic(Duration(milliseconds: 30), (timer) {
//       if (gameTime == 0) return;
//
//       setState(() {
//         for (var fruit in fruits) {
//           if (!fruit.isFallingBack) {
//             fruit.y -= fruit.speed;
//             if (fruit.y <= fruit.peakY) {
//               fruit.isFallingBack = true;
//             }
//           } else {
//             fruit.y += fruit.speed;
//             if (fruit.y > MediaQuery.of(context).size.height) {
//               if (!fruit.isCut) loseLife();
//               fruit.isOffScreen = true;
//             }
//           }
//         }
//
//         fruits.removeWhere((fruit) => fruit.isOffScreen);
//       });
//     });
//   }
//
//   void endGame() {
//     gameTimer.cancel();
//     fruitSpawner.cancel();
//     showDialog(
//       context: context,
//       builder:
//           (_) => AlertDialog(
//             title: Text("Game Over"),
//             content: Text("Your score: $score"),
//             actions: [
//               TextButton(
//                 child: Text("Restart"),
//                 onPressed: () {
//                   Navigator.pop(context);
//                   setState(() {
//                     lives = 3;
//                     score = 0;
//                     fruits.clear();
//                     splashes.clear();
//                     gameTime = 60;
//                   });
//                   startGame();
//                 },
//               ),
//             ],
//           ),
//     );
//   }
//
//   void loseLife() {
//     lives--;
//     if (lives == 0) {
//       endGame();
//     }
//   }
//
//   void cutFruit(FruitData fruit) {
//     setState(() {
//       fruit.isCut = true;
//       score += 10;
//
//       final color = getJuiceColor(fruit.type);
//       splashes.add(
//         SplashData(position: Offset(fruit.x + 50, fruit.y + 50), color: color),
//       );
//     });
//
//     Timer(Duration(milliseconds: 400), () {
//       setState(() {
//         if (splashes.isNotEmpty) splashes.removeAt(0);
//       });
//     });
//
//     Future.delayed(Duration(milliseconds: 300), () {
//       setState(() => fruits.remove(fruit));
//     });
//   }
//
//   Color getJuiceColor(int type) {
//     switch (type) {
//       case 0:
//         return Colors.red; // Apple
//       case 1:
//         return Colors.yellow; // Banana
//       case 2:
//         return Colors.redAccent; // Strawberry
//       case 3:
//         return Colors.green; // Kiwi
//       case 4:
//         return Colors.pinkAccent; // Watermelon
//       case 5:
//         return Colors.orange; // Pineapple
//       default:
//         return Colors.white;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           ...splashes.map(
//             (splash) => Positioned(
//               left: splash.position.dx - splash.size / 2,
//               top: splash.position.dy - splash.size / 2,
//               child: AnimatedOpacity(
//                 duration: Duration(milliseconds: 300),
//                 opacity: splash.opacity,
//                 child: Container(
//                   width: splash.size,
//                   height: splash.size,
//                   decoration: BoxDecoration(
//                     color: splash.color.withOpacity(0.4),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           ...fruits.map(
//             (fruit) => Positioned(
//               left: fruit.x,
//               top: fruit.y,
//               child: GestureDetector(
//                 onPanUpdate: (_) {
//                   if (!fruit.isCut) cutFruit(fruit);
//                 },
//                 child: FruitWidget(fruit: fruit),
//               ),
//             ),
//           ),
//
//           Positioned(
//             top: 40,
//             left: 20,
//             child: Text(
//               "Lives: $lives",
//               style: TextStyle(fontSize: 20, color: Colors.white),
//             ),
//           ),
//           Positioned(
//             top: 40,
//             right: 20,
//             child: Text(
//               "Score: $score",
//               style: TextStyle(fontSize: 20, color: Colors.white),
//             ),
//           ),
//           Positioned(
//             top: 40,
//             left: MediaQuery.of(context).size.width / 2 - 40,
//             child: Text(
//               "Time: $gameTime",
//               style: TextStyle(fontSize: 20, color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class FruitData {
//   double x;
//   double y;
//   bool isFallingBack = false;
//   bool isCut = false;
//   bool isOffScreen = false;
//   double speed;
//   int type;
//   late double peakY;
//
//   FruitData({required this.x, required this.type})
//     : y = 700,
//       speed = 3 + Random().nextDouble() * 2 {
//     peakY = 300 + Random().nextDouble() * 50;
//   }
// }
//
// class FruitWidget extends StatelessWidget {
//   final FruitData fruit;
//   FruitWidget({required this.fruit});
//
//   @override
//   Widget build(BuildContext context) {
//     String path = '';
//     switch (fruit.type) {
//       case 0:
//         path = 'assets/images/apple.png';
//         break;
//       case 1:
//         path = 'assets/images/banana.png';
//         break;
//       case 2:
//         path = 'assets/images/strawberry.png';
//         break;
//       case 3:
//         path = 'assets/images/onange.png';
//         break;
//
//       case 4:
//         path = 'assets/images/pineapple.png';
//         break;
//
//       case 5:
//         path = 'assets/Images/pexels-brian-van-den-heuvel-339534-1313267-removebg-preview.png';
//         break;
//
//     }
//
//     return AnimatedOpacity(
//       duration: Duration(milliseconds: 200),
//       opacity: fruit.isCut ? 0.2 : 1,
//       child: Image.asset(path, width: 100, height: 100),
//     );
//   }
// }
//
// class SplashData {
//   final Offset position;
//   final Color color;
//   double opacity;
//   double size;
//
//   SplashData({required this.position, required this.color})
//     : opacity = 1.0,
//       size = 100.0;
// }


import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(debugShowCheckedModeBanner: false, home: FruitNinjaGame()),
  );
}

class FruitNinjaGame extends StatefulWidget {
  @override
  State<FruitNinjaGame> createState() => _FruitNinjaGameState();
}

class _FruitNinjaGameState extends State<FruitNinjaGame> {
  List<FruitData> fruits = [];
  List<SplashData> splashes = [];
  int lives = 3;
  int score = 0;
  int gameTime = 60;
  late Timer gameTimer;
  late Timer fruitSpawner;

  @override
  void initState() {
    super.initState();
    startGame();
  }

  void startGame() {
    gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (gameTime > 0) {
        setState(() => gameTime--);
      } else {
        endGame();
      }
    });

    fruitSpawner = Timer.periodic(Duration(milliseconds: 1500), (_) {
      if (gameTime == 0) return;

      final rnd = Random();
      final screenWidth = MediaQuery.of(context).size.width;
      double x = rnd.nextDouble() * (screenWidth - 100);
      int type = rnd.nextInt(6);

      fruits.add(FruitData(x: x, type: type));
    });

    Timer.periodic(Duration(milliseconds: 30), (timer) {
      if (gameTime == 0) return;

      setState(() {
        for (var fruit in fruits) {
          if (!fruit.isFallingBack) {
            fruit.y -= fruit.speed;
            if (fruit.y <= fruit.peakY) {
              fruit.isFallingBack = true;
            }
          } else {
            fruit.y += fruit.speed;
            if (fruit.y > MediaQuery.of(context).size.height) {
              if (!fruit.isCut) loseLife();
              fruit.isOffScreen = true;
            }
          }
        }

        fruits.removeWhere((fruit) => fruit.isOffScreen);
      });
    });
  }

  void endGame() {
    gameTimer.cancel();
    fruitSpawner.cancel();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Game Over"),
        content: Text("Your score: $score"),
        actions: [
          TextButton(
            child: Text("Restart"),
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                lives = 3;
                score = 0;
                fruits.clear();
                splashes.clear();
                gameTime = 60;
              });
              startGame();
            },
          ),
        ],
      ),
    );
  }

  void loseLife() {
    lives--;
    if (lives == 0) {
      endGame();
    }
  }

  void cutFruit(FruitData fruit) {
    setState(() {
      fruit.isCut = true;
      score += 10;

      final color = getJuiceColor(fruit.type);
      splashes.add(
        SplashData(position: Offset(fruit.x + 50, fruit.y + 50), color: color),
      );
    });

    Timer(Duration(milliseconds: 400), () {
      setState(() {
        if (splashes.isNotEmpty) splashes.removeAt(0);
      });
    });

    Future.delayed(Duration(milliseconds: 300), () {
      setState(() => fruits.remove(fruit));
    });
  }

  Color getJuiceColor(int type) {
    switch (type) {
      case 0:
        return Colors.red;
      case 1:
        return Colors.yellow;
      case 2:
        return Colors.redAccent;
      case 3:
        return Colors.green;
      case 4:
        return Colors.pinkAccent;
      case 5:
        return Colors.orange;
      default:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          ...splashes.map(
                (splash) => Positioned(
              left: splash.position.dx - splash.size / 2,
              top: splash.position.dy - splash.size / 2,
              child: AnimatedOpacity(
                duration: Duration(milliseconds: 300),
                opacity: splash.opacity,
                child: Container(
                  width: splash.size,
                  height: splash.size,
                  decoration: BoxDecoration(
                    color: splash.color.withOpacity(0.4),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),

          ...fruits.map(
                (fruit) => Positioned(
              left: fruit.x,
              top: fruit.y,
              child: GestureDetector(
                onPanUpdate: (_) {
                  if (!fruit.isCut) cutFruit(fruit);
                },
                child: FruitWidget(fruit: fruit),
              ),
            ),
          ),

          Positioned(
            top: 40,
            left: 20,
            child: Text(
              "Lives: $lives",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: Text(
              "Score: $score",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
          Positioned(
            top: 40,
            left: MediaQuery.of(context).size.width / 2 - 40,
            child: Text(
              "Time: $gameTime",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class FruitData {
  double x;
  double y;
  bool isFallingBack = false;
  bool isCut = false;
  bool isOffScreen = false;
  double speed;
  int type;
  late double peakY;

  FruitData({required this.x, required this.type})
      : y = 700,
        speed = 3 + Random().nextDouble() * 2 {
    peakY = 300 + Random().nextDouble() * 50;
  }
}

class FruitWidget extends StatelessWidget {
  final FruitData fruit;
  FruitWidget({required this.fruit});

  @override
  Widget build(BuildContext context) {
    String path = '';
    String slicedPath = '';

    switch (fruit.type) {
      case 0:
        path = 'assets/images/apple.png';
        slicedPath = 'assets/images/apple_sliced.png';
        break;
      case 1:
        path = 'assets/images/banana.png';
        slicedPath = 'assets/images/banana_sliced.png';
        break;
      case 2:
        path = 'assets/images/strawberry.png';
        slicedPath = 'assets/images/strawberry_sliced.png';
        break;
      case 3:
        path = 'assets/images/kiwi.png';
        slicedPath = 'assets/images/kiwi_sliced.png';
        break;
      case 4:
        path = 'assets/Images/pexels-brian-van-den-heuvel-339534-1313267-removebg-preview.png';
        slicedPath = 'assets/images/watermelon_sliced.png';
        break;
      case 5:
        path = 'assets/images/pineapple.png';
        slicedPath = 'assets/images/pineapple_sliced.png';
        break;
    }

    return AnimatedSwitcher(
      duration: Duration(milliseconds: 300),
      child: Image.asset(
        fruit.isCut ? slicedPath : path,
        key: ValueKey(fruit.isCut),
        width: 100,
        height: 100,
      ),
    );
  }
}

class SplashData {
  final Offset position;
  final Color color;
  double opacity;
  double size;

  SplashData({required this.position, required this.color})
      : opacity = 1.0,
        size = 100.0;
}

import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/shared/widgets/matchcard.dart';
import 'package:vibration/vibration.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/custom_text.dart';
import '../../carram/winner_screen.dart';
import 'iphone6_screen.dart';



class ScreenSize {
  static late double width;
  static late double height;
  static late double cellSize;

  static void init(BuildContext context, int colCount) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    cellSize = width * 0.8 / colCount;
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int rowCount = 16;
  static const int colCount = 10;

  List<List<Color?>> board = List.generate(
    rowCount,
    (_) => List.filled(colCount, null),
  );

  Timer? gameTimer;
  Timer? countdownTimer;
  int remainingTime = 120;
  int score = 0;
  bool isClearing = false;
  Set<int> clearingRows = {};
  Map<int, Color> clearingRowColors = {};
  Tetromino? current;
  final queue = <Tetromino>[];
  Offset? startSwipe;
  DateTime lastSwipeTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    _generateQueue();
    _spawnBlock();
    _startTimers();
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    countdownTimer?.cancel();
    super.dispose();
  }

  void _startTimers() {
    countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (remainingTime > 0) {
          remainingTime--;
        } else {
          gameTimer?.cancel();
          countdownTimer?.cancel();

          showDialog(
            context: context,
            barrierDismissible: false,
            builder:
                (_) => AlertDialog(
                  backgroundColor: AppColors.containerColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: Center(
                    child: const Text(
                      '⏰ time_up!',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  ),

                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        _checkGameResult();
                      },
                      child: const Text(
                        'ok',
                        style: TextStyle(
                          color: Colors.yellowAccent,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
          );
        }
      });
    });

    gameTimer = Timer.periodic(
      const Duration(milliseconds: 800),
      (_) => _moveDown(),
    );
  }

  void _generateQueue() {
    queue.clear();
    for (int i = 0; i < 3; i++) {
      queue.add(Tetromino.random());
    }
  }

  void _spawnBlock() {
    if (isClearing) return;
    current = queue.removeAt(0);
    queue.add(Tetromino.random());
    if (_checkCollision(current!)) {
      gameTimer?.cancel();
      countdownTimer?.cancel();
      _checkGameResult();
    }
  }

  bool _checkCollision(Tetromino t) {
    for (var p in t.shape) {
      int x = t.x + p.x;
      int y = t.y + p.y;
      if (x < 0 ||
          x >= colCount ||
          y < 0 ||
          y >= rowCount ||
          board[y][x] != null) {
        return true;
      }
    }
    return false;
  }

  void _fixBlock() {
    for (var p in current!.shape) {
      int x = current!.x + p.x;
      int y = current!.y + p.y;
      if (y >= 0 && y < rowCount && x >= 0 && x < colCount) {
        board[y][x] = current!.color;
      }
    }
    _clearLines();
    _spawnBlock();
  }

  void _clearLines() {
    if (isClearing) return;
    List<int> fullRows = [];
    for (int y = 0; y < rowCount; y++) {
      if (board[y].every((cell) => cell != null)) {
        fullRows.add(y);
      }
    }

    if (fullRows.isEmpty) return;

    setState(() {
      clearingRows.addAll(fullRows);
      for (int y in fullRows) {
        for (int x = colCount - 1; x >= 0; x--) {
          if (board[y][x] != null) {
            clearingRowColors[y] = board[y][x]!;
            break;
          }
        }
      }
      isClearing = true;
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        for (int y in fullRows.reversed) {
          board.removeAt(y);
          board.insert(0, List.filled(colCount, null));
        }
        score += fullRows.length * 100;
        clearingRows.clear();
        clearingRowColors.clear();
        isClearing = false;
      });
    });
  }

  void _moveDown() {
    if (isClearing || current == null) return;

    setState(() {
      current!.y++;
      if (_checkCollision(current!)) {
        current!.y--;
        _fixBlock();
      }
    });
  }

  void _moveHorizontal(int dir) {
    if (current == null) return;

    setState(() {
      current!.x += dir;
      if (_checkCollision(current!)) {
        current!.x -= dir;
      }
    });
  }

  void _rotateBlock() {
    if (current == null) return;

    setState(() {
      current!.rotate();
      if (_checkCollision(current!)) {
        current!.rotate(reverse: true);
      }
    });
  }

  void _checkGameResult() {
    if (score >= 200) {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => WinnerScreen(points: score)));
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => MatchResultScreen(points: score)),
      );
    }
  }

  void restartGame() {
    setState(() {
      board = List.generate(rowCount, (_) => List.filled(colCount, null));
      score = 0;
      remainingTime = 180;
      _generateQueue();
      _spawnBlock();
      _startTimers();
    });
  }

  Future<void> _dropBlock() async {
    if (current == null || isClearing) return;

    while (true) {
      setState(() {
        current!.y++;
      });

      if (await Vibration.hasVibrator() ?? false) {
        Vibration.vibrate(duration: 10);
      }

      if (_checkCollision(current!)) {
        setState(() {
          current!.y--;
          _fixBlock();
        });
        break;
      }

      // Fast smooth drop
      await Future.delayed(const Duration(milliseconds: 20));
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context, colCount);
    double gridHeight = ScreenSize.cellSize * rowCount;
    double nextBlockSize = 4 * ScreenSize.cellSize;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: SingleChildScrollView(
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Display Next Block preview above Score
                  Column(
                    children: [
                      CustomText(
                        text: 'next_block'.tr(),
                        color: AppColors.whiteColor,
                        fontSize: 15,
                      ),
                      SizedBox(height: 15),

                      Container(
                        width: nextBlockSize,
                        height: nextBlockSize / 2,

                        child: GridView.builder(
                          // shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 8, // 4x4 grid
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                childAspectRatio: 1.0,
                              ),
                          itemBuilder: (context, index) {
                            int x = index % 4;
                            int y = index ~/ 4;

                            Color? color = Colors.transparent;

                            for (var p in queue[0].shape) {
                              int previewX = p.x + 0; // shift into center
                              int previewY = p.y + 0;

                              if (x == previewX && y == previewY) {
                                color = queue[0].color;
                              }
                            }

                            return Container(
                              margin: const EdgeInsets.all(1),
                              decoration: BoxDecoration(color: color),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            CustomText(
                              text: 'score'.tr(),
                              color: AppColors.whiteColor,
                              fontSize: 25,
                            ),
                            CustomText(
                              text: '$score',
                              color: AppColors.tetrisyellow,
                              fontSize: 25,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 50),
                      Column(
                        children: [
                          CustomText(
                            text: ('timer').tr(),
                            color: AppColors.whiteColor,
                            fontSize: 25,
                          ),
                          CustomText(
                            text: '$remainingTime',
                            color: AppColors.tetrisyellow,
                            fontSize: 25,
                          ),
                        ],
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: _rotateBlock,
                    onPanStart:
                        (details) => startSwipe = details.globalPosition,
                    onPanUpdate: (details) {
                      if (startSwipe == null) return;
                      final dx = details.globalPosition.dx - startSwipe!.dx;
                      final dy = details.globalPosition.dy - startSwipe!.dy;
                      final now = DateTime.now();

                      if (dx.abs() > dy.abs()) {
                        if (dx > 20) {
                          _moveHorizontal(1);
                          startSwipe = details.globalPosition;
                        } else if (dx < -20) {
                          _moveHorizontal(-1);
                          startSwipe = details.globalPosition;
                        }
                      } else {
                        if (dy > 20 &&
                            now.difference(lastSwipeTime).inMilliseconds >
                                500) {
                          _dropBlock();
                          lastSwipeTime = now;
                          startSwipe = details.globalPosition;
                        }
                      }
                    },
                    onPanEnd: (_) => startSwipe = null,
                    child: Container(
                      width: ScreenSize.width * 0.8,
                      height: gridHeight,
                      margin: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: AppColors.containerColor,
                        border: Border.all(color: Colors.black),
                      ),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: rowCount * colCount,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: colCount,
                          childAspectRatio: 1.0,
                        ),
                        itemBuilder: (context, index) {
                          int x = index % colCount;
                          int y = index ~/ colCount;

                          Color? color = board[y][x];
                          for (var p in current?.shape ?? []) {
                            if (x == current!.x + p.x &&
                                y == current!.y + p.y) {
                              color = current!.color;
                            }
                          }

                          final isClearingRow = clearingRows.contains(y);
                          final rowColor = clearingRowColors[y];

                          if (color != null && !isClearingRow) {
                            return Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.tetrisline!,
                                  width: 1,
                                ),
                                color: color,
                              ),
                            );
                          } else if (isClearingRow) {
                            return Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.tetrisline!,
                                  width: 0.001,
                                ),
                                color: rowColor ?? Colors.white,
                              ),
                            );
                          } else {
                            return Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.tetrisline!,
                                  width: 1,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

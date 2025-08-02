import 'dart:async';
import 'package:flutter/material.dart';
import 'package:playniya_app/gamings/gaming/block_puzzle_game/game/result_page.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/service/block_puzzle_web_socket_service.dart';
import 'game_logic.dart';
import 'block_shape.dart';
import 'game_widgets.dart';

class BlockPuzzleGameScreen extends StatefulWidget {
  // final WebSocketService webSocketService;
  final String matchOptionId;

  final bool useBonus;
  static const Map<int, Color?> intToColor = {
    0: null,
    1: Colors.red,
    2: Colors.yellow,
    3: Colors.blue,
    4: Colors.green,
    5: Colors.orange,
    6: Colors.purple,
    7: Colors.pink,
    8: Colors.teal,
    9: Colors.indigo,
    10: Colors.amber,
  };

  static Color? getColor(int val) => intToColor[val];

  //? may be used later on
  // final String userName;
  // final List<Map<String, dynamic>> players;
  // final Map<String, dynamic>? gameData;
  // final String currentRoomId;
  // final String mySessionId;
  // final int numberOfPlayers;
  // final num winningAmount;
  // final num bettingAmount;
  final String userUniqueId;
  const BlockPuzzleGameScreen({
    super.key,
    // required this.webSocketService,
    required this.matchOptionId,
    required this.userUniqueId,
    required this.useBonus,
  });

  @override
  State<BlockPuzzleGameScreen> createState() => _BlockPuzzleGameScreenState();
}

class _BlockPuzzleGameScreenState extends State<BlockPuzzleGameScreen>
    with TickerProviderStateMixin {
  StreamSubscription? _webSocketSubscription;
  String? _currentPlayerId,
      currentGameStatus,
      myPlayerId,
      mySessionId,
      currentRoomId;
  // currentActivePlayer,
  bool? isBoardSetupDone;
  Map<String, dynamic>? _gameState;
  // JSON data storage variable in server
  Map<String, dynamic> serverJsonData = {};

  //! data
  // String uniqueId = "1749548110768";
  String? uniqueId;

  // String uniqueId = "1749703909450";
  int countdown = 3;

  // ! to be updated by websocket
  List<List<Color?>> grid = List.generate(10, (_) => List.filled(10, null));
  // List<List<Color?>>? grid;
  List<List<Color?>> previewGrid = List.generate(
    10,
    (_) => List.filled(10, null),
  );
  int score = 0;
  int opponentScore = 0;
  int? timeLeft;
  // Timer? gameTimer;
  bool isPaused = false;
  bool soundEnabled = true;

  // Drag and drop state
  BlockShape? draggingBlock;
  bool isDragging = false;
  BlockShape? pressedBlock;

  // Next blocks
  List<BlockShape> nextBlocks = [];

  // Animation controllers
  late AnimationController _clearAnimationController;
  late Animation<double> _clearAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // New animation controller for tap effect
  late AnimationController _tapAnimationController;
  late Animation<double> _tapAnimation;

  // Track which cells are being cleared
  Set<String> cellsBeingCleared = {};

  List<List<List<int>>> parseShapes(dynamic data) {
    return (data as List).map<List<List<int>>>((shape) {
      try {
        final List<dynamic> rows = shape['rows'];
        final int width = shape['width'];
        final int height = shape['height'];

        List<List<int>> matrix = [];

        for (int rowIndex = 0; rowIndex < height; rowIndex++) {
          List<int> row = [];

          for (int colIndex = 0; colIndex < width; colIndex++) {
            // This gives correct value directly
            int value = rows[rowIndex * width + colIndex];
            row.add(value);
          }

          matrix.add(row);
        }

        return matrix;
      } catch (e) {
        print("❌ Error parsing shape: $e");
        return [];
      }
    }).toList();
  }

  List<List<int>> reshapeBoard(List<dynamic> flatBoard, int rows, int cols) {
    return List.generate(rows, (r) {
      return List.generate(cols, (c) {
        int index = r * cols + c;
        return flatBoard[index];
      });
    });
  }

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    uniqueId = widget.userUniqueId;
    // nextBlocks = GameLogic.generateNextBlocks();
    // startTimer();
    _listenToGameUpdates();
  }

  void _listenToGameUpdates() {
    _webSocketSubscription = WebSocketService.instance.messages.listen((
      message,
    ) {
      String type = message['type'];
      Map<String, dynamic>? data = message['data'];
      if (type == 'state-update') {
        final gameStatus = message['data']['gameStatus'];
        final data = message['data'];
        var playerData = _getCurrentPlayerData(data);

        switch (gameStatus) {
          case 'in-progress':
            var opponentData = _getOpponentData(data);
            var shapes = parseShapes(playerData['currentPieces']);
            var board = reshapeBoard(playerData['board'], 10, 10);

            setState(() {
              nextBlocks = GameLogic.generateNextBlocks(shapes);
              score = playerData['score'];
              opponentScore = opponentData['score'];
            });
            break;

          case 'finished':
            _showGameOverDialog(data, playerData['id']);
            print('🔴 message: $message');
            break;

          // Add more cases if needed
          default:
            break;
        }
      }

      if (type == 'countdown-update') {
        setState(() {
          countdown = message['data']['countdown'];
        });
        print('🔴 message: $message');
      }

      if (type == 'timer-update') {
        setState(() {
          timeLeft = message['data']['secondsRemaining'];
        });
        print('🔴 message: $message');
      }

      //
    });
  }

  dynamic _getCurrentPlayerData(data) {
    // print("🔴players: ${data['players']}");

    for (var player in data['players'].values) {
      // print('🔴 player: $player');
      if (player['uniqueId'] == uniqueId) {
        return player;
      }
    }
  }

  dynamic _getOpponentData(data) {
    // print("🔴players: ${data['players']}");

    for (var player in data['players'].values) {
      // print('🔴 player: $player');
      if (player['uniqueId'] != uniqueId) {
        return player;
      }
    }
  }

  void _initializeAnimations() {
    _clearAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _clearAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _clearAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Tap animation for next blocks
    _tapAnimationController = AnimationController(
      duration: const Duration(microseconds: 150),
      vsync: this,
    );
    _tapAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(
        parent: _tapAnimationController,
        curve: Curves.elasticOut,
      ),
    );
  }

  void _showGameOverDialog(gameData, playerSessionId) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder:
            (_) => FirstScreen(
              gameData: gameData,
              playerSessionId: playerSessionId,
            ),
      ),
    );
  }

  void _restartGame() {
    setState(() {
      grid = List.generate(10, (_) => List.filled(10, null));
      previewGrid = List.generate(10, (_) => List.filled(10, null));
      score = 0;
      timeLeft = 180;
      isPaused = false;
      draggingBlock = null;
      isDragging = false;
      pressedBlock = null;
      cellsBeingCleared.clear();
    });
    // nextBlocks = GameLogic.generateNextBlocks();
    // startTimer();
  }

  void updatePreview(BlockShape block, int dropRow, int dropCol) {
    // Calculate actual start position
    int startRow = dropRow - (block.dragStartRow ?? 0);
    int startCol = dropCol - (block.dragStartCol ?? 0);

    // Only show preview if block can actually be placed
    if (GameLogic.canPlaceBlock(block, startRow, startCol, grid)) {
      previewGrid = GameLogic.updatePreview(block, dropRow, dropCol, grid);
    } else {
      // Clear preview if block cannot be placed
      previewGrid = List.generate(10, (_) => List.filled(10, null));
    }
    setState(() {});
  }

  void placeBlock(BlockShape block, int startRow, int startCol) {
    if (GameLogic.canPlaceBlock(block, startRow, startCol, grid)) {
      GameLogic.placeBlock(block, startRow, startCol, grid);
      // WebSocketService.instance.placePiece(block.index!, startRow, startCol);
      if (block.index != null) {
        WebSocketService.instance.placePiece(block.index!, startCol, startRow);
      }
      nextBlocks.remove(block);
      // score += 10;
      checkAndClearLines();
      print('💥 grid: $grid');

      if (nextBlocks.isEmpty) {
        // nextBlocks = GameLogic.generateNextBlocks();
      }
    }
  }

  void checkAndClearLines() {
    Map<String, List<int>> completedLines = GameLogic.getCompletedLines(grid);
    List<int> rowsToClear = completedLines['rows']!;
    List<int> colsToClear = completedLines['cols']!;

    if (rowsToClear.isNotEmpty || colsToClear.isNotEmpty) {
      // Mark specific cells that will be cleared
      cellsBeingCleared.clear();
      for (int row in rowsToClear) {
        for (int col = 0; col < 10; col++) {
          cellsBeingCleared.add('$row-$col');
        }
      }
      for (int col in colsToClear) {
        for (int row = 0; row < 10; row++) {
          cellsBeingCleared.add('$row-$col');
        }
      }

      _clearAnimationController.forward().then((_) {
        GameLogic.clearLines(rowsToClear, colsToClear, grid);
        // score += (rowsToClear.length + colsToClear.length) * 100;
        _clearAnimationController.reset();
        cellsBeingCleared.clear();
        setState(() {});
      });
    }
  }

  @override
  void dispose() {
    // gameTimer?.cancel();
    _webSocketSubscription?.cancel();
    _clearAnimationController.dispose();
    _pulseController.dispose();
    _tapAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/Images/blockpuzzletetris.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                GameWidgets.buildHeader(
                  score: score,
                  countdown: countdown,
                  playerScore: opponentScore,
                  timeLeft: timeLeft,
                  onSoundToggle: () {},
                  onSettings: () {},
                ),
                Expanded(flex: 2, child: Center(child: _buildGameGrid())),
                _buildNextBlocksArea(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameGrid() {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          double cellSize = constraints.maxWidth / 10;
          double gridHeight = cellSize * 10;
          return Container(
            width: constraints.maxWidth,
            height: gridHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFD3E6EA).withOpacity(1),
                width: 5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD3E6EA).withOpacity(.5),
                  blurRadius: 8,
                  spreadRadius: 8,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 10,
                crossAxisSpacing: 0,
                mainAxisSpacing: 0,
              ),
              itemCount: 100,
              itemBuilder: (context, index) {
                int row = index ~/ 10;
                int col = index % 10;
                return DragTarget<BlockShape>(
                  onWillAccept: (data) {
                    updatePreview(data!, row, col);
                    return true;
                  },
                  onLeave: (data) {
                    previewGrid = List.generate(
                      10,
                      (_) => List.filled(10, null),
                    );
                    setState(() {});
                  },
                  onAccept: (block) {
                    int startRow = row - (block.dragStartRow ?? 0);
                    int startCol = col - (block.dragStartCol ?? 0);
                    // todo update place block logic
                    // print('🟡 block: $block');
                    placeBlock(block, startRow, startCol);
                    isDragging = false;
                    draggingBlock = null;
                    previewGrid = List.generate(
                      10,
                      (_) => List.filled(10, null),
                    );
                    setState(() {});
                  },
                  builder: (context, candidateData, rejectedData) {
                    return _buildGridCell(row, col);
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridCell(int row, int col) {
    final bool isPlacedBlock = grid[row][col] != null;
    final bool isPreviewing = previewGrid[row][col] != null;
    final String cellKey = '$row-$col';
    final bool isCellBeingCleared = cellsBeingCleared.contains(cellKey);

    return AnimatedBuilder(
      animation: _clearAnimation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF193245),
            border: Border.all(
              color: Colors.white.withOpacity(0.4),
              width: 0.2,
            ),
            borderRadius: BorderRadius.circular(1),
          ),
          child: Builder(
            builder: (context) {
              if (!isPlacedBlock && !isPreviewing) {
                return const SizedBox.shrink();
              }

              return Transform.scale(
                // Only apply scale animation to cells that are being cleared
                scale:
                    (isPlacedBlock && isCellBeingCleared)
                        ? _clearAnimation.value
                        : 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow:
                        isPlacedBlock
                            ? [
                              BoxShadow(
                                color: Colors.white.withOpacity(1),
                                blurRadius: 1,
                                spreadRadius: 1,
                              ),
                            ]
                            : null,
                    color: isPlacedBlock ? grid[row][col] : Colors.transparent,
                    border: Border.all(
                      color:
                          isPlacedBlock
                              ? AppColors.whiteColor
                              : AppColors.whiteColor!,
                      width: 3,
                    ),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildNextBlocksArea() {
    return Container(
      height: 150,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(
          color: AppColors.whiteColor.withOpacity(0.5),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children:
            nextBlocks.map((block) => _buildDraggableBlock(block)).toList(),
      ),
    );
  }

  Widget _buildDraggableBlock(BlockShape block) {
    return Listener(
      onPointerDown: (details) {
        setState(() {
          pressedBlock = block;
        });

        // Start tap animation
        _tapAnimationController.forward().then((_) {
          _tapAnimationController.reverse();
        });

        // Calculate drag start position
        double blockSizeWithMargin = 18.0 + (0.5 * 2);
        double padding = 8.0;
        int col =
            ((details.localPosition.dx - padding) / blockSizeWithMargin)
                .floor();
        int row =
            ((details.localPosition.dy - padding) / blockSizeWithMargin)
                .floor();

        if (row >= 0 &&
            row < block.shape.length &&
            col >= 0 &&
            col < block.shape[row].length &&
            block.shape[row][col] != 0) {
          block.dragStartRow = row;
          block.dragStartCol = col;
        } else {
          block.dragStartRow = 0;
          block.dragStartCol = block.shape[0].indexWhere((b) => b != 0);
        }
      },
      onPointerUp: (details) {
        setState(() {
          pressedBlock = null;
        });
      },
      child: Draggable<BlockShape>(
        data: block,
        onDragStarted:
            () => setState(() {
              isDragging = true;
              draggingBlock = block;
              pressedBlock = null;
            }),
        onDragEnd: (details) {
          setState(() {
            isDragging = false;
            draggingBlock = null;
            pressedBlock = null;
            previewGrid = List.generate(10, (_) => List.filled(10, null));
          });
        },
        feedback: Transform.scale(
          scale: 2.2,
          child: GameWidgets.buildBlockWidget(block, isDragging: true),
        ),
        childWhenDragging: Opacity(
          opacity: 0.3,
          child: GameWidgets.buildBlockWidget(block),
        ),
        child: AnimatedContainer(
          duration: const Duration(microseconds: 200),
          // Transform matrix for scaling and translation
          transform:
              Matrix4.identity()
                ..translate(0.0, pressedBlock == block ? -150.0 : 0.5, 0.0)
                // Scale: 1.0 = normal size, 1.4 = 40% bigger
                ..scale(pressedBlock == block ? 3 : 1.0),
          child: Container(
            // Add visual feedback with shadow when pressed
            decoration:
                pressedBlock == block
                    ? BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    )
                    : null,
            child: GameWidgets.buildBlockWidget(block),
          ),
        ),
      ),
    );
  }
}
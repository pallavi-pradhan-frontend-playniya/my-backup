import 'package:flutter/material.dart';
import 'package:playniya_app/gamings/gaming/block_puzzle_game/tutorial/second/widget.dart';
import 'dart:async';
import '../../../../../core/theme/app_colors.dart';
import '../first/widget.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game Tutorial UI',
      theme: ThemeData(brightness: Brightness.dark, fontFamily: 'Arial'),
      home: const TutorialScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});
  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen>
    with SingleTickerProviderStateMixin {
  late Timer _timer;
  bool _showPastedBlock = false;
  bool _isAnimationActive = true;
  bool _linesAreFlashing = false;
  bool _linesAreCleared = false;
  bool _isAnimationReady = false;

  late AnimationController _animationController;
  final GlobalKey _startKey = GlobalKey();
  final GlobalKey _endKey = GlobalKey();
  static const int gridDim = 10;

  @override
  void initState() {
    super.initState();
    _setupTimer();
    _setupAnimation();
    _setupPostFrameCallback();
  }

  void _setupTimer() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (mounted && _isAnimationActive) {
        setState(() {
          _linesAreCleared = _linesAreFlashing = false;
          _showPastedBlock = !_showPastedBlock;
          if (!_showPastedBlock && _isAnimationReady) {
            _animationController.forward(from: 0.0);
          }
        });
      }
    });
  }

  void _setupAnimation() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed &&
          _isAnimationActive &&
          mounted) {
        setState(() {
          _showPastedBlock = _linesAreFlashing = true;
        });
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted && _isAnimationActive) {
            setState(() {
              _linesAreFlashing = false;
              _linesAreCleared = true;
            });
          }
        });
      }
    });
  }

  void _setupPostFrameCallback() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_startKey.currentContext != null &&
          _endKey.currentContext != null &&
          mounted) {
        setState(() {
          _isAnimationReady = true;
          if (_isAnimationActive && !_showPastedBlock) {
            _animationController.forward(from: 0.0);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildAnimatedPiece(double cellSize) => AnimatedBuilder(
    animation: _animationController,
    child: TetrisWidgets.buildDraggablePiece(cellSize),
    builder: (context, child) {
      final RenderBox? startBox =
          _startKey.currentContext?.findRenderObject() as RenderBox?;
      final RenderBox? endBox =
          _endKey.currentContext?.findRenderObject() as RenderBox?;
      if (startBox == null || endBox == null) return const SizedBox.shrink();

      final currentOffset = Tween<Offset>(
        begin: startBox.localToGlobal(Offset.zero),
        end: endBox.localToGlobal(Offset.zero),
      ).transform(_animationController.value);

      return _animationController.status != AnimationStatus.completed
          ? Positioned(
            top: currentOffset.dy,
            left: currentOffset.dx,
            child: child!,
          )
          : const SizedBox.shrink();
    },
  );

  Widget _buildTutorialModal(BuildContext context, double cellSize) => Center(
    child: Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          width: MediaQuery.of(context).size.width * 0.85,
          height: MediaQuery.of(context).size.height / 1.39,
          decoration: BoxDecoration(
            color: const Color(0xFF485864),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white.withOpacity(0.8),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 15,
                spreadRadius: 5,
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  '2. Clear Lines = Points',
                  //  "clear_text".tr(),
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Clear full lines to earn points and make space.',
                  //"clear_message".tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 18),
                TetrisWidgets.buildGameBoard(
                  cellSize: cellSize,
                  gridDim: gridDim,
                  showPastedBlock: _showPastedBlock,
                  linesAreFlashing: _linesAreFlashing,
                  linesAreCleared: _linesAreCleared,
                  endKey: _endKey,
                ),
                const SizedBox(height: 18),
                TetrisWidgets.buildNextPiecesSection(
                  cellSize: cellSize,
                  gridDim: gridDim,
                  context: context,
                  showPastedBlock: _showPastedBlock,
                  isAnimationActive: _isAnimationActive,
                  startKey: _startKey,
                ),
                const SizedBox(height: 10),
                TetrisWidgets.buildPageIndicator(),
                const SizedBox(height: 10),
                TutorialWidgets2.buildNextButton(context, () {

                }),
              ],
            ),
          ),
        ),
        _buildCloseButton(),
      ],
    ),
  );

  Widget _buildCloseButton() => Positioned(
    top: 0,
    right: 0,
    child: GestureDetector(
      onTap: () {
        setState(() => _isAnimationActive = false);
        _timer.cancel();
        _animationController.stop();
      },
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.tetrisred,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.whiteColor, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: IconButton(
          icon: const Icon(Icons.close, color: AppColors.whiteColor, size: 24),
          onPressed: () {},
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final double gridWidth = MediaQuery.of(context).size.width * 0.65;
    final double cellSize = gridWidth / gridDim;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/Images/blockpuzzletetris.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          _buildTutorialModal(context, cellSize),
          if (_isAnimationReady && !_showPastedBlock && _isAnimationActive)
            _buildAnimatedPiece(cellSize),
        ],
      ),
    );
  }
}

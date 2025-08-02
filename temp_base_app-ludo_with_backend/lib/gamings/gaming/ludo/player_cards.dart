
import 'dart:ui';
import 'package:flutter/material.dart';
import 'dice.dart';
import '../data/service/ludo_web_socket_service.dart';

class PlayerCardWidget extends StatefulWidget {
  final WebSocketService webSocketService;
  final String playerName;
  final String playerImage;
  final int? diceValue;
  final bool isCurrentUser;
  final bool isEmpty;
  final bool isCurrentTurn;
  final Color playerColor;

  const PlayerCardWidget({
    Key? key,
    required this.playerName,
    required this.playerImage,
    this.diceValue,
    required this.webSocketService,
    this.isCurrentUser = false,
    this.isEmpty = false,
    this.isCurrentTurn = false,
    required this.playerColor,
  }) : super(key: key);

  @override
  State<PlayerCardWidget> createState() => _PlayerCardWidgetState();
}

class _PlayerCardWidgetState extends State<PlayerCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int lives = 3; // ❤️ Add life counter

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    );

    if (widget.isCurrentTurn) {
      _controller.forward();
    }

    // 🧠 Listen for end of 30 sec
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {
          if (lives > 0) {
            lives--;
          }
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant PlayerCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isCurrentTurn && widget.isCurrentTurn) {
      _controller.reset();
      _controller.forward();
    } else if (oldWidget.isCurrentTurn && !widget.isCurrentTurn) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isEmpty) return _buildEmptyCard();

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: widget.isCurrentTurn
              ? RoundedRectProgressPainter(
            progress: 1.0 - _controller.value,
            color: Colors.orangeAccent,
          )
              : null,
          child: Container(
            width: 150,
            decoration: BoxDecoration(
              color: widget.playerColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: _buildCardContent(),
          ),
        );
      },
    );
  }

  Widget _buildCardContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(4, 4, 4, 0),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  widget.playerImage.isNotEmpty
                      ? widget.playerImage
                      : 'assets/match_macking/j.png',
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
              ),
              widget.isCurrentTurn
                  ? AnimatedDiceWidget(webSocketService: widget.webSocketService)
                  : const SizedBox(width: 24),
            ],
          ),
        ),

        // 🔁 Player name + hearts in single row
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0, top: 2.0, left: 8.0, right: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 👤 Player name and "You" badge
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        widget.playerName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          shadows: [Shadow(blurRadius: 1.0, color: Colors.black)],
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (widget.isCurrentUser) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'You',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // ❤️ Hearts aligned right
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(3, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Icon(
                      Icons.favorite,
                      size: 16,
                      color: index < lives ? Colors.red : Colors.grey.withOpacity(0.3),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }


  Widget _buildEmptyCard() {
    return Container(
      width: 0,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.5), width: 2),
      ),
    );
  }
}

// 🧠 Painter for progress ring
class RoundedRectProgressPainter extends CustomPainter {
  final double progress;
  final Color color;

  RoundedRectProgressPainter({
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final RRect fullRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(16),
    );

    final Path path = Path()..addRRect(fullRect);
    final PathMetric metric = path.computeMetrics().first;
    final Path extractPath = metric.extractPath(0, metric.length * progress);

    canvas.drawPath(extractPath, progressPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

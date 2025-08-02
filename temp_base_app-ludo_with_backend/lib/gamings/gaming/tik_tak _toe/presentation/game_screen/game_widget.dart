import 'package:flutter/material.dart';

class GameCell extends StatelessWidget {
  final String symbol;
  final VoidCallback onTap;

  const GameCell({
    super.key,
    required this.symbol,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: symbol == 'X'
                  ? Text(
                symbol,
                style:  TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFF7676),
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 2,
                      color: Color(0xFF5F7579),
                    ),
                    Shadow(
                      offset: Offset(-1, -1),
                      blurRadius: 2,
                      color: Color(0xFF5F7579),
                    ),
                    Shadow(
                      blurRadius: 2,
                      color: Color(0xFF5F7579),
                    ),
                  ],
                ),
              )
                  : symbol == 'O'
                  ? Text(
                symbol,
                style:  TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD2D906),
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 2,
                      color: Color(0xFF5F7579),
                    ),
                    Shadow(
                      offset: Offset(-1, -1),
                      blurRadius: 2,
                      color: Color(0xFF5F7579),
                    ),
                    Shadow(
                      blurRadius: 2,
                      color: Color(0xFF5F7579),
                    ),
                  ],
                ),
              )
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
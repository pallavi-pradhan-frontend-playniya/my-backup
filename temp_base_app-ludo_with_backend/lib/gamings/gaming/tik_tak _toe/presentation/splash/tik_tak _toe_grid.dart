import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../core/theme/app_colors.dart';


class TicTacToeGrid extends StatelessWidget {
  final Animation<Color?>? colorAnimation;
  TicTacToeGrid({this.colorAnimation});

  Widget _buildGridCell(String letter, Color color) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        child: Text(
          letter,
          style: GoogleFonts.wendyOne(
            fontSize: 131,
            fontWeight: FontWeight.w400,
            color: color,
            shadows: [
              Shadow(
                offset: Offset(2, 2),
                blurRadius: 4,
                color: Colors.black.withOpacity(0.3),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyCell() => Expanded(child: Container());

  Widget _buildVerticalDivider() => Container(
    width: 4,
    decoration: BoxDecoration(
      color: Color(0xFFA1C5CB),
      borderRadius: BorderRadius.circular(2),
      boxShadow: [BoxShadow(color: Colors.white.withOpacity(0.5), blurRadius: 6)],
    ),
  );

  Widget _buildHorizontalDivider() => Container(
    height: 4,
    decoration: BoxDecoration(
      color: Color(0xFFA1C5CB),
      borderRadius: BorderRadius.circular(2),
      boxShadow: [BoxShadow(color: Colors.white.withOpacity(0.5), blurRadius: 6)],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 1.5,
      height: MediaQuery.of(context).size.height / 2,
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                AnimatedBuilder(
                  animation: colorAnimation!,
                  builder: (context, child) =>
                      _buildGridCell('T', colorAnimation!.value ??  AppColors.red),
                ),
                _buildVerticalDivider(),
                _buildGridCell('I', AppColors.red),
                _buildVerticalDivider(),
                _buildGridCell('C', AppColors.red),
              ],
            ),
          ),
          _buildHorizontalDivider(),
          Expanded(
            child: Row(
              children: [
                _buildGridCell('O', AppColors.tetrisyellow),
                _buildVerticalDivider(),
                _buildGridCell('A', AppColors.buttonColor),
                _buildVerticalDivider(),
                _buildEmptyCell(),
              ],
            ),
          ),
          _buildHorizontalDivider(),
          Expanded(
            child: Row(
              children: [
                _buildGridCell('E', AppColors.tetrisyellow),
                _buildVerticalDivider(),
                _buildEmptyCell(),
                _buildVerticalDivider(),
                _buildGridCell('C',AppColors.buttonColor),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final borderColor =Color(0xFF9CC1C8);
    final borderRadius = 3.0;
    final lineWidth = 10.0;

    final paint = Paint()
      ..color = borderColor
    //  ..strokeWidth = lineWidth
      ..style = PaintingStyle.stroke;

    final thirdWidth = size.width / 3;
    final thirdHeight = size.height / 3;

    // Vertical rectangles (as thick lines with border radius)
    final vertical1 = RRect.fromRectAndRadius(
      Rect.fromLTWH(thirdWidth - lineWidth / 2, 0, lineWidth, size.height),
      Radius.circular(borderRadius),
    );
    final vertical2 = RRect.fromRectAndRadius(
      Rect.fromLTWH(thirdWidth * 2 - lineWidth / 2, 0, lineWidth, size.height),
      Radius.circular(borderRadius),
    );

    // Horizontal rectangles
    final horizontal1 = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, thirdHeight - lineWidth / 2, size.width, lineWidth),
      Radius.circular(borderRadius),
    );
    final horizontal2 = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, thirdHeight * 2 - lineWidth / 2, size.width, lineWidth),
      Radius.circular(borderRadius),
    );

    // Draw all rounded rectangle lines
    canvas.drawRRect(vertical1, paint);
    canvas.drawRRect(vertical2, paint);
    canvas.drawRRect(horizontal1, paint);
    canvas.drawRRect(horizontal2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


import 'package:flutter/material.dart';

class BoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final borderColor = const Color(0xFF94BDC4);
    final outlineColor = const Color(0xFF94BDC4);
    final shadowColor = Color(0xFF94BDC4);
    final borderRadius = 5.0;
    final lineWidth = 10.0;

    final thirdWidth = size.width / 3;
    final thirdHeight = size.height / 3;

    // Shadow paint
    final shadowPaint = Paint()
      ..color = shadowColor
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    // Fill paint
    final fillPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke;

    // Outline paint
    final outlinePaint = Paint()
      ..color = outlineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Create shadow offset
    final shadowOffset = 3.0;

    // Vertical rectangles with shadows and outlines
    final vertical1 = RRect.fromRectAndRadius(
      Rect.fromLTWH(thirdWidth - lineWidth / 2, 0, lineWidth, size.height),
      Radius.circular(borderRadius),
    );
    final vertical1Shadow = RRect.fromRectAndRadius(
      Rect.fromLTWH(thirdWidth - lineWidth / 2 + shadowOffset, shadowOffset, lineWidth, size.height),
      Radius.circular(borderRadius),
    );

    final vertical2 = RRect.fromRectAndRadius(
      Rect.fromLTWH(thirdWidth * 2 - lineWidth / 2, 0, lineWidth, size.height),
      Radius.circular(borderRadius),
    );
    final vertical2Shadow = RRect.fromRectAndRadius(
      Rect.fromLTWH(thirdWidth * 2 - lineWidth / 2 + shadowOffset, shadowOffset, lineWidth, size.height),
      Radius.circular(borderRadius),
    );

    // Horizontal rectangles with shadows and outlines
    final horizontal1 = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, thirdHeight - lineWidth / 2, size.width, lineWidth),
      Radius.circular(borderRadius),
    );
    final horizontal1Shadow = RRect.fromRectAndRadius(
      Rect.fromLTWH(shadowOffset, thirdHeight - lineWidth / 2 + shadowOffset, size.width, lineWidth),
      Radius.circular(borderRadius),
    );

    final horizontal2 = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, thirdHeight * 2 - lineWidth / 2, size.width, lineWidth),
      Radius.circular(borderRadius),
    );
    final horizontal2Shadow = RRect.fromRectAndRadius(
      Rect.fromLTWH(shadowOffset, thirdHeight * 2 - lineWidth / 2 + shadowOffset, size.width, lineWidth),
      Radius.circular(borderRadius),
    );

    // Draw shadows first
    canvas.drawRRect(vertical1Shadow, shadowPaint);
    canvas.drawRRect(vertical2Shadow, shadowPaint);
    canvas.drawRRect(horizontal1Shadow, shadowPaint);
    canvas.drawRRect(horizontal2Shadow, shadowPaint);

    // Draw filled rectangles
    canvas.drawRRect(vertical1, fillPaint);
    canvas.drawRRect(vertical2, fillPaint);
    canvas.drawRRect(horizontal1, fillPaint);
    canvas.drawRRect(horizontal2, fillPaint);

    // Draw outlines
    canvas.drawRRect(vertical1, outlinePaint);
    canvas.drawRRect(vertical2, outlinePaint);
    canvas.drawRRect(horizontal1, outlinePaint);
    canvas.drawRRect(horizontal2, outlinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(LudoTriangleApp());

class LudoTriangleApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFF1F1B2E),
        body: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Center(
            child: CustomPaint(
              size: Size(800, 450),
              painter: ThreePlayerLudoPainter(),
            ),
          ),
        ),
      ),
    );
  }
}

class ThreePlayerLudoPainter extends CustomPainter {
  static const double _margin = 19;
  static const double _dividerWidth = 152;
  static const double _dividerHeight = 100;
  @override
  void paint(Canvas canvas, Size size) {
    final double margin = _margin;
    final double dividerWidth = _dividerWidth;
    final double dividerHeight = _dividerHeight;

    final bottom = Offset(size.width / 2, size.height - margin);
    final topLeft = Offset(margin, margin);
    final topRight = Offset(size.width - margin, margin);

    final center = Offset(
      (topLeft.dx + topRight.dx + bottom.dx) / 3,
      (topLeft.dy + topRight.dy + bottom.dy) / 3,
    );

    final paint = Paint()..style = PaintingStyle.fill;

    Offset shrinkTowardsCenter(Offset point, double factor) {
      return Offset(
        center.dx + (point.dx - center.dx) * factor,
        center.dy + (point.dy - center.dy) * factor,
      );
    }

    const double shrinkFactor = 0.99;

    final pTopLeft = shrinkTowardsCenter(topLeft, shrinkFactor);
    final pTopRight = shrinkTowardsCenter(topRight, shrinkFactor);
    final pBottom = shrinkTowardsCenter(bottom, shrinkFactor);
    const Color _yellowColor = Color(0xFFFFEA00);
    const Color _redColor = Color(0xFFD13333);
    const Color _blueColor = Color(0xFF14DCFF);

    void drawTriangle(List<Offset> points, List<Color> colors) {
      final path =
          Path()
            ..moveTo(points[0].dx, points[0].dy)
            ..lineTo(points[1].dx, points[1].dy)
            ..lineTo(points[2].dx, points[2].dy)
            ..close();

      final shader = LinearGradient(
        colors: colors,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromPoints(points[1], points[2]));

      paint.shader = shader;
      canvas.drawPath(path, paint);
      paint.shader = null;
    }

    // Triangles
    drawTriangle([center, pTopLeft, pTopRight], [_yellowColor, _yellowColor]);
    drawTriangle([center, pTopLeft, pBottom], [_redColor, _redColor]);
    drawTriangle([center, pTopRight, pBottom], [_blueColor, _blueColor]);

    // Divider lines
    final gapPaint =
        Paint()
          ..color = Color(0xFF1F1B2E)
          ..strokeWidth = 100
          ..style = PaintingStyle.stroke;

    canvas.drawLine(pTopLeft, center, gapPaint);
    canvas.drawLine(pTopRight, center, gapPaint);
    canvas.drawLine(pBottom, center, gapPaint);

    // 🎨 Colored Grid Box function
    void drawRotatedBox(double angle, Offset position, Color fillColor) {
      final radians = angle * pi / 180;
      canvas.save();
      canvas.translate(position.dx, position.dy);
      canvas.rotate(radians);

      final rect = Rect.fromCenter(
        center: Offset(-31, 0),
        width: dividerWidth,
        height: dividerHeight,
      );

      // Base rectangle
      paint.color = Colors.white;
      paint.shader = null;
      canvas.drawRect(rect, paint);

      const int rows = 3;
      const int cols = 6;

      final double cellWidth = rect.width / cols;
      final double cellHeight = rect.height / rows;

      final gridPaint =
          Paint()
            ..color = Colors.blueGrey
            ..strokeWidth = 1;

      // 🟥 Fill some L-shape grid cells
      final fillPaint = Paint()..color = fillColor;

      for (int row = 1; row < rows; row++) {
        for (int col = 0; col < 5; col++) {
          // Create L shape: fill top row & first column
          if (row == 1 || col == 4) {
            final cellRect = Rect.fromLTWH(
              rect.left + col * cellWidth,
              rect.top + row * cellHeight,
              cellWidth,
              cellHeight,
            );
            canvas.drawRect(cellRect, fillPaint);
          }
        }
      }

      // Grid lines
      for (int i = 1; i < cols; i++) {
        double x = rect.left + i * cellWidth;
        canvas.drawLine(Offset(x, rect.top), Offset(x, rect.bottom), gridPaint);
      }
      for (int i = 1; i < rows; i++) {
        double y = rect.top + i * cellHeight;
        canvas.drawLine(Offset(rect.left, y), Offset(rect.right, y), gridPaint);
      }

      canvas.restore();
    }

    // 🟥 Red (bottom), 🟡 Yellow (top left), 🔵 Blue (top right)
    drawRotatedBox(
      -149.773,
      Offset((center.dx + topLeft.dx) / 2, (center.dy + topLeft.dy) / 2),
      Color(0xFFFFEA00),
    );
    drawRotatedBox(
      -30.227,
      Offset((center.dx + topRight.dx) / 2, (center.dy + topRight.dy) / 2),
      Color(0xFF14DCFF),
    );
    drawRotatedBox(
      90,
      Offset((center.dx + bottom.dx) / 2, (center.dy + bottom.dy) / 2),
      Color(0xFFD13333),
    );

    // Crown triangle
    final crownSize = 59.0;
    final p1 = Offset(center.dx, center.dy - crownSize);
    final p2 = Offset(center.dx - crownSize * 0.86, center.dy + crownSize / 2);
    final p3 = Offset(center.dx + crownSize * 0.864, center.dy + crownSize / 2);

    paint.color = Color(0xFF14DCFF);
    canvas.drawPath(
      Path()
        ..moveTo(center.dx, center.dy)
        ..lineTo(p1.dx, p1.dy)
        ..lineTo(p3.dx, p3.dy)
        ..close(),
      paint,
    );

    paint.color = Color(0xFFD13333);
    canvas.drawPath(
      Path()
        ..moveTo(center.dx, center.dy)
        ..lineTo(p2.dx, p2.dy)
        ..lineTo(p3.dx, p3.dy)
        ..close(),
      paint,
    );

    paint.color = Color(0xFFFFEA00);
    canvas.drawPath(
      Path()
        ..moveTo(center.dx, center.dy)
        ..lineTo(p1.dx, p1.dy)
        ..lineTo(p2.dx, p2.dy)
        ..close(),
      paint,
    );

    final borderPaint =
        Paint()
          ..color = Colors.black
          ..strokeWidth = 0
          ..style = PaintingStyle.stroke;

    final crownBorder =
        Path()
          ..moveTo(p1.dx, p1.dy)
          ..lineTo(p3.dx, p3.dy)
          ..lineTo(p2.dx, p2.dy)
          ..close();

    canvas.drawPath(crownBorder, borderPaint);

    canvas.drawLine(center, p1, borderPaint);
    canvas.drawLine(center, p2, borderPaint);
    canvas.drawLine(center, p3, borderPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

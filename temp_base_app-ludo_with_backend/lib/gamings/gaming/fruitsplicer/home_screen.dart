import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FruitSplicerLogo(),
    ),
  );
}

class FruitSplicerLogo extends StatefulWidget {
  const FruitSplicerLogo({super.key});

  @override
  State<FruitSplicerLogo> createState() => _FruitSplicerLogoState();
}

class _FruitSplicerLogoState extends State<FruitSplicerLogo> {
  double shiftX = 0;

  @override
  void initState() {
    super.initState();
    // Shift left after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        shiftX = -5; // shift bottom half even less to the left
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final double baseTop = MediaQuery.of(context).size.height / 3;

    return Scaffold(
      backgroundColor: const Color(0xFF161623),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Top half - slightly higher, centered
            Positioned(
              top: baseTop - 100,
              child: ClipPath(
                clipper: DiagonalClip(topHalf: true),
                child: _buildFruitRichText(),
              ),
            ),
            // Bottom half - slightly lower, shifted left after delay
            Positioned(
              top: baseTop - 95, // Adjust vertical position slightly lower
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                transform: Matrix4.translationValues(shiftX, 0, 0),
                child: ClipPath(
                  clipper: DiagonalClip(topHalf: false),
                  child: _buildFruitRichText(),
                ),
              ),
            ),
            // "Splicer" script text
            // "Splicer" script text
            Positioned(
              bottom: MediaQuery.of(context).size.height / 1.49 - 140,
              child: Transform.rotate(
                angle: -8.788 * 3.1416 / 180, // converting degrees to radians
                child: Text(
                  '         Splicer',
                  style: GoogleFonts.pacifico(
                    fontSize: 80,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Multicolored "FRUIT" using RichText
  Widget _buildFruitRichText() {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 150,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black45),
          ],
        ),
        children: const [
          TextSpan(text: 'F', style: TextStyle(color: Color(0xFF5E35B1))),
          TextSpan(text: 'R', style: TextStyle(color: Color(0xFF00838F))),
          TextSpan(text: 'U', style: TextStyle(color: Color(0xFFFFC107))),
          TextSpan(text: 'I', style: TextStyle(color: Color(0xFFD32F2F))),
          TextSpan(text: 'T', style: TextStyle(color: Color(0xFF43A047))),
        ],
      ),
    );
  }
}

class DiagonalClip extends CustomClipper<Path> {
  final bool topHalf;

  DiagonalClip({required this.topHalf});

  @override
  Path getClip(Size size) {
    final path = Path();
    double tiltY = size.height * 0.5;

    if (topHalf) {
      path.moveTo(0, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width, tiltY - 20);
      path.lineTo(0, tiltY + 20);
    } else {
      path.moveTo(0, tiltY + 20);
      path.lineTo(size.width, tiltY - 20);
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}

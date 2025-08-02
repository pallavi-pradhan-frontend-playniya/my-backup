import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GamingCard extends StatelessWidget {
  final int index;
  final bool isSelected;
  final Function(int) onTap;

  const GamingCard({
    super.key,
    required this.index,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final titles = ['Gaming\nChallenges', 'Opinion-Based\nGaming', 'Fantasy\nSports'];
    final imageMain = [
      'assets/interests/gaming_image-removebg-preview (1) 1.png',
      'assets/interests/opinion-removebg-preview 2.png',
      'assets/interests/fantasy_sports-removebg-preview 1.png',
    ];
    final imageOverlay1 = [
      'assets/interests/Group 138.png',
      'assets/interests/opinion-removebg-preview 1.png',
      'assets/interests/fantasy-removebg-preview 1.png',
    ];
    final imageOverlay2 = [
      'assets/interests/Group 139.png',
      null,
      null,
    ];

    final double width = isSelected ? 311.85 : 283.5;
    final double height = isSelected ? 184.14 : 167.4;
    final double borderRadius = isSelected ? 18.81 : 17.1;
    final double borderWidth = isSelected ? 3.6 : 0.9;
    final double shadowBlur = isSelected ? 3.96 : 3.6;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: const Color(0xFF418996), width: borderWidth),
          gradient: const LinearGradient(
            colors: [Color(0xFF30294F), Color(0xFF131020)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: shadowBlur,
              offset: Offset(0, shadowBlur),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              left: 200,
              top: 0,
              child: Image.asset(
                'assets/interests/Ellipse 75.png',
                width: 100,
                height: 100,
              ),
            ),
            Positioned(
              top: 24,
              child: Opacity(
                opacity: 0.56,
                child: Image.asset(
                  imageMain[index],
                  width: 80,
                  height: 162,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (imageOverlay1[index] != null)
              Positioned(
                left: 85,
                top: 35,
                child: Image.asset(
                  imageOverlay1[index]!,
                  width: 68,
                  height: 144,
                ),
              ),
            if (imageOverlay2[index] != null)
              Positioned(
                left: 130,
                bottom: 52,
                child: Image.asset(
                  imageOverlay2[index]!,
                  width: 29,
                  height: 110,
                ),
              ),
            Positioned(
              right: 10,
              bottom: 0,
              child: Text(
                titles[index],
                textAlign: TextAlign.right,
                style: GoogleFonts.signika(
                  color: Colors.white,
                  fontSize: 31.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.26,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.78),
                      blurRadius: 3.6,
                      offset: const Offset(1.8, 2.7),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

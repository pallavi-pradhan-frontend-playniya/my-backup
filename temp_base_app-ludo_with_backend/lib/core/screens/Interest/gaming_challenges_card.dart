import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GamingChallengesCard extends StatelessWidget {
  const GamingChallengesCard({Key? key}) : super(key: key);
  // Move constants outside the build method
  static const String _ellipseImagePath = 'assets/Images/Ellipse 75.png';
  static const String _mainGamingImagePath = 'assets/Images/gaming_image-removebg-preview (1) 1.png';
  static const String _controller1ImagePath = 'assets/Images/Group 138.png';
  static const String _controller2ImagePath = 'assets/Images/Group 139.png';
    // Design constants
    static const double _cardWidth = 283.5;
    static const double _cardHeight = 167.4;
    static const double _borderRadius = 17.1;
    static const double _borderWidth = 0.9;
    static const Color _borderColor = Color(0xFF418996);
    static const List<Color> _gradientColors = [Color(0xFF30294F), Color(0xFF131020)];
    static const double _shadowBlur = 3.6;
   static const double _shadowYOffset = 3.6;

  @override
  Widget build(BuildContext context) {
        return Center(
          child: Container(
            width: _cardWidth,
            height: _cardHeight,
           decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_borderRadius),
              border: Border.all(color: _borderColor, width: _borderWidth),
              gradient: const LinearGradient(
                colors: _gradientColors,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: _shadowBlur,
                  spreadRadius: 0,
                  offset: Offset(0, _shadowYOffset),
                ),
            ],
          ),
          child: Stack(
            children: [
              // Enlarged Ellipse Image
              Positioned(
                left: 200,
                top: 0,
                child: Image.asset(
                  _ellipseImagePath,
                  width: 100,
                  height: 100,
                ),
              ),
              // Main Gaming Image with opacity
              Positioned(
                top: 5,
                child: Opacity(
                  opacity: 0.56,
                  child: Image.asset(
                    _mainGamingImagePath,
                    width: 134.1,
                    height: 162,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Controller 1 Image
              Positioned(
                left: 100,
                bottom: 62,
                child: Image.asset(
                  _controller1ImagePath,
                  width: 18,
                  height: 61,
                ),
              ),
              // Controller 2 Image
              Positioned(
                left: 120,
                bottom: 52,
                child: Image.asset(
                  _controller2ImagePath,
                  width: 29,
                  height: 110,
                ),
              ),
              // Gaming Challenges Text
              Positioned(
                right: 10,
                bottom: 0,
                child: Text(
                  'gaming_challenges'.tr(),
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
                        offset: Offset(1.8, 2.7),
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

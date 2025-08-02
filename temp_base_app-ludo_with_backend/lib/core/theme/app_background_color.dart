import 'dart:ui';
import 'package:flutter/material.dart';

class BackgroundColor extends StatelessWidget {
  const BackgroundColor({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      constraints: BoxConstraints.expand(),
      decoration: const BoxDecoration(
        color: Color(0xFF131020),
      ),
      child: Stack(
        children: [
          _buildGradient(screenWidth * -0.205, screenHeight * -0.16, screenWidth * 0.9, screenHeight * 0.5, 0xFF418996, 0.4),
          _buildGradient(screenWidth * -0.50, screenHeight * 0.28, screenWidth * 1.29, screenHeight * 0.5, 0xFF964141, 0.3),
          _buildGradient(screenWidth * 0.1, screenHeight * 0.04, screenWidth * 0.9, screenHeight * 0.5, 0xFF418996, 0.3),
          _buildGradient(screenWidth * 0.505, screenHeight * 0.65, screenWidth * 0.9, screenHeight * 0.5, 0xFF418996, 0.4),

          // Blur Effect
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90.0),
            child: Container(color: Colors.transparent),
          ),
        ],
      ),
    );
  }

  Widget _buildGradient(double left, double top, double width, double height, int color, double opacity) {
    return Positioned(
      left: left,
      top: top,
      width: width,
      height: height,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          gradient: RadialGradient(
            colors: [
              Color(color).withAlpha((opacity * 255).toInt()),
              Colors.transparent,
            ],
            radius: 0.8,
          ),
        ),
      ),
    );
  }
}
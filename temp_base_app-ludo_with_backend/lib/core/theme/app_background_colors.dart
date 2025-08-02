import 'dart:ui';
import 'package:flutter/material.dart';

import 'backgroundEffectImage.dart';

class BackgroundEffect extends StatelessWidget {
  const BackgroundEffect({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
      // Gradient positioning helpers
      double _leftTopGradientX(double screenWidth) => screenWidth * -0.205;
      double _leftTopGradientY(double screenHeight) => screenHeight * -0.16;
      double _leftCenterGradientX(double screenWidth) => screenWidth * -0.50;
      double _leftCenterGradientY(double screenHeight) => screenHeight * 0.28;
      double _rightTopGradientX(double screenWidth) => screenWidth * 0.1;
      double _rightTopGradientY(double screenHeight) => screenHeight * 0.04;
      double _bottomGradientX(double screenWidth) => screenWidth * 0.505;
      double _bottomGradientY(double screenHeight) => screenHeight * 0.65;

      // Gradient dimensions
      double _gradientWidth(double screenWidth) => screenWidth * 0.9;
      double _gradientHeight(double screenHeight) => screenHeight * 0.5;
      double _largeGradientWidth(double screenWidth) => screenWidth * 1.29;

    return Container(
      constraints: BoxConstraints.expand(),
      decoration: const BoxDecoration(
        color: Color(0xFF131020),
      ),
      child: Stack(
        children: [
                    _buildGradient(_leftTopGradientX(screenWidth), _leftTopGradientY(screenHeight),
                                       _gradientWidth(screenWidth), _gradientHeight(screenHeight), 0xFF418996, 0.4),
                   _buildGradient(_leftCenterGradientX(screenWidth), _leftCenterGradientY(screenHeight),
                                       _largeGradientWidth(screenWidth), _gradientHeight(screenHeight), 0xFF964141, 0.3),
                    _buildGradient(_rightTopGradientX(screenWidth), _rightTopGradientY(screenHeight),
                                       _gradientWidth(screenWidth), _gradientHeight(screenHeight), 0xFF418996, 0.3),
                   _buildGradient(_bottomGradientX(screenWidth), _bottomGradientY(screenHeight),
                                       _gradientWidth(screenWidth), _gradientHeight(screenHeight), 0xFF418996, 0.4),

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

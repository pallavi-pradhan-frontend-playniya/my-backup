import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedSplashImage extends StatelessWidget {
  final String imagePath;
  final double left;
  final double top;
  final double angle;
  final Animation<double>? animation;

  const AnimatedSplashImage({
    super.key,
    required this.imagePath,
    required this.left,
    required this.top,
    required this.angle,
    this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: AnimatedBuilder(
        animation: animation ?? const AlwaysStoppedAnimation(1.0),
        builder: (context, child) {
          return Transform.rotate(
            angle: angle * pi / 180,
            child: Transform.scale(
              scale: animation?.value ?? 1.0,
              child: Opacity(
                opacity: 0.13,
                child: Image.asset(imagePath, width: 100, height: 100),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'app_background_colors.dart';
import 'backgroundEffectImage.dart';


class BackgroundImageEffect extends StatelessWidget {
  const BackgroundImageEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: const [
          BackgroundEffect(),
          BackgroundEffectImages(),
        ],
      ),
    );
  }
}

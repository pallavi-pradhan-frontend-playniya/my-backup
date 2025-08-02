
// otp_background_image.dart
import 'dart:ui';
import 'package:flutter/cupertino.dart';

class ImageWithBackground extends StatelessWidget {
  const ImageWithBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 1.1, sigmaY: 1.1),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.6,
              height: MediaQuery.of(context).size.width * 0.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF30294F).withOpacity(0.83),
                    const Color(0xFF584F82),
                  ],
                ),
              ),
            ),
          ),
        ),
        Container(
          width: MediaQuery.of(context).size.width * 0.45,
          height: MediaQuery.of(context).size.width * 0.35,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/Cybersecurity and password authentication.png"),
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}
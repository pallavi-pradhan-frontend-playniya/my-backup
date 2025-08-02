
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class FantasySports extends StatelessWidget {
    const FantasySports({Key? key}) : super(key: key);

    @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double cardWidth = constraints.maxWidth;
        double cardHeight = constraints.maxHeight;

        double baseSize = cardWidth < cardHeight ? cardWidth : cardHeight;

        double titleFontSize = (baseSize * 0.12).clamp(20, 34);
           double imageWidth = (baseSize * 0.6).clamp(150, 268);
           double imageHeight = (baseSize * 0.67).clamp(167, 300);

        return Stack(
          children: [
            // Image: Bottom Right
            Positioned(
              bottom: -1,
              right: -1,
              child: Opacity(
                opacity: 0.27,
                child: Image.asset(
                  'assets/images/bat-ball 1.png',
                  width: imageWidth,
                  height: imageHeight,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Title: Top Left
            Positioned(
              top: cardHeight * 0.12,
              left: cardWidth * 0.06,
              child: Text(
                'fantasy_sport'.tr(),
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Encode Sans SC',
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w500,
                  height: 1.25,
                  letterSpacing: 0.8,
                  shadows: const [
                    Shadow(
                      blurRadius: 20,
                      color: Color.fromRGBO(150, 65, 65, 0.3),
                      offset: Offset(4, 2),
                    ),
                  ],
                ),
              ),
            ),

            // Subtitle: Bottom Left with gradient text
            Positioned(
              bottom: cardHeight * 0.08,
              left: cardWidth * 0.05,
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white, Color(0xFF964141)],
                ).createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: Text(
                  'fantasy_sport_text'.tr(),
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 30,
                    fontWeight: FontWeight.w300,
                    height: 0.93,
                    letterSpacing: 0.6,

                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

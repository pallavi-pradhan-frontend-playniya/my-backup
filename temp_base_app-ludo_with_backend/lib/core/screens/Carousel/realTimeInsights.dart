
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RealTimeInsightsText extends StatelessWidget {
  const RealTimeInsightsText({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double cardWidth = constraints.maxWidth;
        double cardHeight = constraints.maxHeight;

        double baseSize = cardWidth < cardHeight ? cardWidth : cardHeight;

         double titleFontSize = (baseSize * 0.15).clamp(30, 40);
         double subtitleFontSize = (baseSize * 0.10).clamp(20, 35);
         double imageWidth = (baseSize * 0.6).clamp(200, 268);
         double imageHeight = (baseSize * 0.7).clamp(220, 300);

        return Stack(
          children: [
            // Image: Bottom Right
            Positioned(
              bottom: -1,
              right: -1,
              child: Opacity(
                opacity: 0.27,
                child: Image.asset(
                  'assets/images/graphs 1.png',
                  width: imageWidth,
                  height: imageHeight,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Title: Top Left
            Positioned(
              top: 49,
              left: 25,
              child: Text(
                'real_time_insights'.tr(),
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
              bottom: 35,
              left: 20,
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white, Color(0xFF964141)],
                ).createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: Text(
                  'real_time_insights_text'.tr(),
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: subtitleFontSize,
                    fontWeight: FontWeight.w300,
                    height: 28 / 30,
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

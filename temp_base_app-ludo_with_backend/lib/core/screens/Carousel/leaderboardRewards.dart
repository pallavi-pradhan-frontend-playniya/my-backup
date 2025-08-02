import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LeaderboardRewardsText extends StatelessWidget {
  const LeaderboardRewardsText({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double cardWidth = constraints.maxWidth;
        double cardHeight = constraints.maxHeight;

        double baseSize = cardWidth < cardHeight ? cardWidth : cardHeight;

        double titleFontSize = (baseSize * 0.12).clamp(20, 34);
        double imageWidth = (baseSize * 0.6).clamp(180, 268);
        double imageHeight = (baseSize * 0.7).clamp(200, 300);

        return Stack(
          children: [
            // Image: Bottom Right
            Positioned(
              bottom: -1,
              right: -1,
              child: Opacity(
                opacity: 0.27,
                child: Image.asset(
                  'assets/images/img.png',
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
                'leaderboard_rewards'.tr(),
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Encode Sans SC',
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w500,
                  height: 1.00,
                  letterSpacing: 0.3,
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
              bottom: 39,
              left: 20,
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white, Color(0xFF964141)],
                ).createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: Text(
                  'leaderboard_rewards_text'.tr(),
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 27,
                    fontWeight: FontWeight.w300,
                    height: 0.93, // Simplified from 28/30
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

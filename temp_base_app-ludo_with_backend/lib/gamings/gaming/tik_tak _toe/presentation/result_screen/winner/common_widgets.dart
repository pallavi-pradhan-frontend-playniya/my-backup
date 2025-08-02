import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../core/theme/app_colors.dart';

class ResultTextTitle extends StatelessWidget {
  final String text;
  final bool isWin;
  final double rotationAngle;
  final double fontSize; // Added
  final FontWeight? fontWeight; // Already added

  const ResultTextTitle({
    super.key,
    required this.text,
    required this.isWin,
    this.rotationAngle = -0.12,
    required this.fontSize, // Updated
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    final gradientColors = isWin
        ? const [
      Color(0xFFFFFFFF),
      Color(0xFF52ACD9),
      Color(0xFF2A96CC),
      Color(0xFF1F8FC9),
      Color(0xFF056494),
      Color(0xFF015481),
      Color(0xFF005280),
    ]
        : const [
      Color(0xFFFFFFFF),
      Color(0xFFFA3D31),
      Color(0xFFF53B2F),
      Color(0xFFED382C),
      Color(0xFFAB1B14),
      Color(0xFF9C150F),
      Color(0xFF8B0D09),
    ];

    final shadowColor =
    isWin ? const Color(0xFF002646) : const Color(0xFF98130D);

    return Transform(
      transform: Matrix4.identity()..rotateZ(rotationAngle),
      alignment: Alignment.center,
      child: Stack(
        children: [
          // Stroke layer
          Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.lalezar(
              fontSize: fontSize, // Use the custom fontSize
              fontWeight: fontWeight, // Use the custom fontWeight
              height: 0.91,
              letterSpacing: 8,
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 6
                ..color = AppColors.whiteColor,
              shadows: [
                Shadow(
                  offset: const Offset(7, 7),
                  blurRadius: 2,
                  color: shadowColor.withOpacity(1.0),
                ),
              ],
            ),
          ),

          // Gradient fill layer with ShaderMask
          ShaderMask(
            shaderCallback: (bounds) {
              return LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: gradientColors,
              ).createShader(bounds);
            },
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: GoogleFonts.lalezar(
                fontSize: fontSize, // Use the custom fontSize
                fontWeight: fontWeight, // Use the custom fontWeight
                height: 0.91,
                letterSpacing: 8,
                color:AppColors.whiteColor, // This will be masked by the shader
                shadows: [
                  Shadow(
                    offset: const Offset(0, 0),
                    blurRadius: 2,
                    color: shadowColor.withOpacity(1.0),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class RankBadge extends StatelessWidget {
  final String rankEmoji;
  final double cardWidth;

  const RankBadge({
    super.key,
    required this.rankEmoji,
    required this.cardWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: -5,
      left: cardWidth / 2 + cardWidth * 0.30,
      child: Text(
        rankEmoji,
        style: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(
              blurRadius: 2,
              color: AppColors.whiteColor,
              offset: Offset(1, 1),
            ),
          ],
        ),
      ),
    );
  }
}
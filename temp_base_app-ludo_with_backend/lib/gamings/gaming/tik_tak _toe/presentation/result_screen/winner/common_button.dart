import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../../core/theme/app_colors.dart';

class GradientButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Gradient gradient;
  final VoidCallback onPressed;

  const GradientButton({
    super.key,
    required this.text,
    required this.icon,
    required this.gradient,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth * 0.95,
      height: screenHeight * 0.06,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.whiteColor, size: 20),
            SizedBox(width: screenWidth * 0.02),
            Text(
              text,
              style: GoogleFonts.poppins(
                color:AppColors.whiteColor,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PlayerProfileCard extends StatelessWidget {
  final String name;
  final String score;
  final String imagePath;
  final bool isMainPlayer;
  final bool isWinner;

  const PlayerProfileCard({
    super.key,
    required this.name,
    required this.score,
    required this.imagePath,
    this.isMainPlayer = false,
    this.isWinner = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final width = isMainPlayer ? screenWidth * 0.42 : screenWidth * 0.40;
    final height = isMainPlayer ? screenHeight * 0.18 : screenHeight * 0.16;
    final profileSize = isMainPlayer ? screenWidth * 0.2 : screenWidth * 0.15;

    return SizedBox(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color:
              isMainPlayer
                  ? const Color(0xFFFFF6DD)
                  : AppColors.whiteColor,
              border:
              isMainPlayer
                  ? Border.all(width: 3, color: const Color(0xFFFBAF5B))
                  : null,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color:
                  isMainPlayer
                      ? const Color(0xFFFBAF5B).withOpacity(1)
                      : const Color(0xFF94BDC4).withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 3,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(),
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF364E5B),
                  ),
                ),
                Text(
                  'Your Score',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF364E5B),
                  ),
                ),
                Text(
                  score,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF364E5B),
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: -profileSize * 0.5,
            left: (width - profileSize) / 2,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: profileSize,
                  height: profileSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                    isMainPlayer
                        ? const Color(0xFF37404C)
                        : const Color(0xFF30485c),
                    border: Border.all(
                      color:
                      isMainPlayer ? const Color(0xFFFBAF5B) : AppColors.whiteColor,
                      width: isMainPlayer ? 3 : 2,
                    ),
                    boxShadow: [
                      isMainPlayer
                          ? BoxShadow(
                        color: Color(0xFFFBAF5B).withOpacity(1),
                        blurRadius: 10,
                        offset: Offset(1, -1),
                        spreadRadius: 3,
                      )
                          : BoxShadow(color: Colors.transparent),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(imagePath, fit: BoxFit.cover),
                  ),
                ),
                if (isMainPlayer)
                  Positioned(
                    top: -25,
                    left: (profileSize - 24) / 2-15,
                    child: Image.asset(
                      'Images/crown.png',

                      fit: BoxFit.fill,
                    ),
                  ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
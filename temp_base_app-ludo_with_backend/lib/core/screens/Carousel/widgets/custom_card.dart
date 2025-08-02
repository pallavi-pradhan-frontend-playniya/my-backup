import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
    final double? width;
    final double? height;
    final BorderRadius? borderRadius;
    final Color? backgroundColor;

    const CustomCard({
      super.key,
      required this.child,
      this.width = 206.1,
      this.height = 400,
      this.borderRadius = const BorderRadius.all(Radius.circular(24)),
      this.backgroundColor,
   });

  @override
  Widget build(BuildContext context) {
        // Use MediaQuery to make card responsive to screen size if no explicit dimensions provided
        final screenSize = MediaQuery.of(context).size;
        final cardWidth = width ?? screenSize.width * 0.5;
        final cardHeight = height ?? screenSize.height * 0.55;
        final themeBackgroundColor = backgroundColor ?? AppColors.gradientStart;
    return Container(
            width: cardWidth,
            height: cardHeight,
      decoration: BoxDecoration(
        color: themeBackgroundColor,
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 50,
            spreadRadius: 0,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: child,
      ),
    );
  }
}

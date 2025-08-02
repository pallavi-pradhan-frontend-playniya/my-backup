import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';


class CommonContainer extends StatelessWidget {
  final String text;
  final Color borderColor;
  final Color containerColor;
  final double borderRadius;
  final double padding;
  final TextAlign textAlign;

  const CommonContainer({
    required this.text,
    this.borderColor = Colors.black,
    this.borderRadius = 10.0,
    this.padding = 20.0,
    required this.containerColor,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth * 0.8,
      height: screenHeight * 0.1,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: containerColor,
        border: Border.all(color: borderColor, width: 2),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        textAlign: textAlign,
        style: TextStyle(
          fontSize: 30,
          color: AppColors.whiteColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

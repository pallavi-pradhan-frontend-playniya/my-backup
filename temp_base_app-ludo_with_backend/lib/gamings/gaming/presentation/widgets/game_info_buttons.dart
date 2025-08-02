import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';


class GameInfoButtons extends StatelessWidget {


  const GameInfoButtons({
    Key? key,
  }) : super(key: key);

  Widget _buildButton(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        width: 130, // Consider making width more flexible if needed
        decoration: BoxDecoration(
          color: AppColors.gradientStart, // Ensure this color is defined in AppColors
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.whiteColor,
              letterSpacing: 2.041,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildButton('GUIDE'.tr(), () {
          // onGuideTap(); // Example: Call parent's method
          print("Guide button tapped");
        }),
        _buildButton('PAST_GAMES'.tr(), () {
          // onPastGamesTap(); // Example: Call parent's method
          print("Past Games button tapped");
        }),
      ],
    );
  }
}
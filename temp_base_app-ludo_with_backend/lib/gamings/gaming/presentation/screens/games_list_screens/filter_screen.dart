import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_colors.dart';


class FloatingFilterButton extends StatelessWidget {
  final VoidCallback onTap;

  const FloatingFilterButton({
    Key? key,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 30, // Adjusted for better placement, avoid overlapping system navigation
      child: Center(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 130, // Slightly wider for better text fit
            height: 45, // Slightly taller for better tap target
            decoration: BoxDecoration(
                color: AppColors.background.withOpacity(0.9), // Added opacity
                borderRadius: BorderRadius.circular(25), // More rounded
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: Offset(0,4),
                  )
                ]
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center, // Center content
              children: [
                Icon(
                  Icons.filter_alt_outlined,
                  color: AppColors.whiteColor,
                  size: 20,
                ),
                SizedBox(width: 8),
                Text(
                  "filter".tr(),
                  style: TextStyle(
                    fontSize: 14, // Increased font size
                    fontWeight: FontWeight.w600,
                    color: AppColors.whiteColor,
                  ),
                ),
                // Icon( // Arrow down might be redundant if it opens a bottom sheet
                //   Icons.keyboard_arrow_down,
                //   color: AppColors.whiteColor,
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

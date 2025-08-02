import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';


class GameTypeTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const GameTypeTabs({
    Key? key,
    required this.selectedIndex,
    required this.onTabSelected,
  }) : super(key: key);

  Widget _buildSelectableButton(BuildContext context, String text, int index) {
    final bool isActive = selectedIndex == index;
    return GestureDetector(
      onTap: () => onTabSelected(index),
      child: Container(
        height: 26, // Slightly increased height for better tapability
        // width: MediaQuery.of(context).size.width / 3.6, // Adjusted for padding
        padding: EdgeInsets.symmetric(horizontal: 12), // Added padding
        constraints: BoxConstraints(minWidth: MediaQuery.of(context).size.width / 4),
        decoration: BoxDecoration(
          color: isActive ? AppColors.buttonColor : Colors.transparent,
          border: Border.all(color: AppColors.whiteColor.withOpacity(0.7)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontFamily: "Mulish",
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: AppColors.whiteColor,
            ),
            overflow: TextOverflow.ellipsis,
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
        _buildSelectableButton(context, "Tournaments".tr(), 0),
        _buildSelectableButton(context, "Head2Head".tr(), 1),
        _buildSelectableButton(context, "Practice".tr(), 2),
      ],
    );
  }
}
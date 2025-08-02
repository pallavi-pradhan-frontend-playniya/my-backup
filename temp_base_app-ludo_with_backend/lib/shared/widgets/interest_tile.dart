import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/text_style.dart';
import 'package:playniya_app/core/theme/app_colors.dart';


class InterestTile extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const InterestTile({
    Key? key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: MediaQuery.of(context).size.width * (isSelected ? 0.85 : 0.8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.selectedBorder : AppColors.primaryBorder,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: (isSelected ? AppColors.selectedBorder : AppColors.primaryBorder)
                  .withOpacity(0.4),
              blurRadius: 4,
              spreadRadius: 3,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Align(
            alignment: Alignment.bottomRight,
            child: Text(
              title,
              style: AppTextStyles.topic,
            ),
          ),
        ),
      ),
    );
  }
}

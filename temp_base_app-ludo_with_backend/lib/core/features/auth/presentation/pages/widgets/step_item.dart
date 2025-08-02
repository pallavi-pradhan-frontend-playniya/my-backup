import 'package:flutter/material.dart';

import '../../../../../theme/app_colors.dart';

class StepItem extends StatelessWidget {
  final int index;
  final String title;
  final String subtitle;
  final bool isLast;

  const StepItem({
    super.key,
    required this.index,
    required this.title,
    required this.subtitle,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: AppColors.buttonColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.buttonColor.withOpacity(0.5),
                    spreadRadius: 4,
                    blurRadius: 15,
                  ),
                ],
              ),
            ),
            if (!isLast)
              Container(width: 2, height: 64, color: AppColors.buttonColor),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  )),
              const SizedBox(height: 4),
              Text(subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.w200,
                  )),
              SizedBox(height: isLast ? 0 : 32),
            ],
          ),
        ),
      ],
    );
  }
}

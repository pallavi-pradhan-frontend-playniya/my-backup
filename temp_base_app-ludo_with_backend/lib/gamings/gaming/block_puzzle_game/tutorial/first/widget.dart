import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';


class TutorialWidgets2 {

  static Widget buildSmallBlock(Color color, double size) {
    return Container(
      width: size,
      height: size,
      margin: const EdgeInsets.all(0.5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * 0.1),
        border: Border.all(color: Colors.white.withOpacity(.8), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.3),
            blurRadius: 2,
            offset: const Offset(1, 1),
          ),
        ],
      ),
    );
  }

  static Widget buildTetrisPiece(
      List<List<int>> shape,
      Color color,
      double blockSize,
      ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children:
      shape.map((r) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children:
          r.map((c) {
            return c == 1
                ? buildSmallBlock(color, blockSize)
                : SizedBox(width: blockSize + 1, height: blockSize + 1);
          }).toList(),
        );
      }).toList(),
    );
  }

  static Widget buildBackgroundImage() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/Images/blockpuzzletetris.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  static Widget buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.8), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 2,
                offset: const Offset(1, 1),
              ),
            ],
          ),
        ),
        const SizedBox(width: 18),
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: Colors.grey[600],
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.6), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 2,
                offset: const Offset(1, 1),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static Widget buildNextButton(BuildContext context, VoidCallback onPressed) {
    return SizedBox(
      width: MediaQuery.of(context).size.width/3,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.tetrisgreen,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          side: BorderSide(color:AppColors.whiteColor, width: 2),
          shadowColor: Colors.black.withOpacity(0.5),
          elevation: 8,
        ),
        child: Text(
          'NEXT',
          //"next".tr(),
          style: const TextStyle(
            color: AppColors.whiteColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                color: Colors.black54,
                blurRadius: 2,
                offset: Offset(1, 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
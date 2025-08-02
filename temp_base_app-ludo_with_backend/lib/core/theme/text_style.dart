import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  // static const TextStyle title = TextStyle(
  //   fontSize: 22,
  //   fontWeight: FontWeight.bold,
  //   color: Colors.white,
  // );

  static const TextStyle topic = TextStyle(
    fontSize: 18,
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontFamily: "Signika",
  );

  static TextStyle title= TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.whiteColor,
    fontFamily: 'Poppins',
  );
  static TextStyle titleBold = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.whiteColor,
    fontFamily: 'Poppins',
  );

  static const TextStyle titleLight = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.whiteColor,
    fontFamily: 'Poppins',
  );
  static const TextStyle subtitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: AppColors.whiteColor,
    fontFamily: 'Poppins',
  );
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/core/theme/background_effect.dart';

import '../../../../../core/theme/app_colors.dart';

class VerifiedScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          BackgroundEffect(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      'your_document_has_been_approved!'.tr(),
                      style: TextStyle(
                        color:  AppColors.whiteColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        fontFamily: "Poppins",
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: 30),
                  Icon(
                    Icons.check_circle_outline,
                    color:  AppColors.green,
                    size: 109,
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

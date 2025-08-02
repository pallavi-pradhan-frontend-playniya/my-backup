import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/shared/widgets/matchcard.dart';

import 'package:playniya_app/shared/widgets/match_custom_button.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../routes/route_names.dart';

class MatchResultScreen extends StatelessWidget {
  final int points;

  const MatchResultScreen({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MatchResultCard(size: size, points: points, isWinner: false),

                SizedBox(height: height * 0.05),
                MatchCustomButton(
                  text: 'try_again'.tr(),
                  bgColor: AppColors.tetrisgreen,
                  textColor: AppColors.whiteColor,
                  onTap: () {
                    Navigator.pushReplacementNamed(
                      context,
                      RouteNames.IPhone12Screen,
                    );
                  },
                ),
                SizedBox(height: height * 0.05),
                MatchCustomButton(
                  text: 'back'.tr(),
                  bgColor: AppColors.whiteColor,
                  textColor: AppColors.background,
                  onTap:
                      () => Navigator.pushReplacementNamed(
                        context,
                        RouteNames.PoorNetworkScreen,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

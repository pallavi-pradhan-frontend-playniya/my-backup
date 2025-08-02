import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:playniya_app/shared/widgets/match_custom_button.dart';
import 'package:playniya_app/routes/route_names.dart';
import 'package:playniya_app/shared/widgets/custom_text.dart';
import 'package:playniya_app/shared/widgets/matchcard.dart';

import '../../../../../core/theme/app_colors.dart';

class MatchMakingScreen extends StatelessWidget {
  const MatchMakingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                text: 'online_multiPlayer'.tr(),
                color: AppColors.tetrisyellow,
                fontSize: 15,
              ),
              const MatchCard(),
              SizedBox(height: height * 0.04),
              MatchCustomButton(
                text: 'try_again'.tr(),
                bgColor: AppColors.tetrisgreen,
                textColor: AppColors.whiteColor,
                onTap: () {
                  Navigator.pushNamed(context, RouteNames.IPhone12Screen);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

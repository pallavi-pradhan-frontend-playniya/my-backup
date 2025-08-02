import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/shared/widgets/match_custom_button.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../routes/route_names.dart';
import 'package:playniya_app/shared/widgets/custom_text.dart';

class PoorNetworkScreen extends StatelessWidget {
  const PoorNetworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.only(top: 50, bottom: 50),
                height: size.height / 3,
                width: size.width * 0.9,
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.containerColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.wifi_off_sharp,
                      size: 97,
                      color: AppColors.whiteColor,
                    ),
                    const SizedBox(height: 20),
                    CustomText(
                      text: ('poor_network').tr(),
                      fontSize: 24,
                      color: Color(0xFFFF0000),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              MatchCustomButton(
                text: ('try_again').tr(),
                bgColor: Color(0xFFFF5353),
                textColor: AppColors.whiteColor,
                onTap: () {
                  Navigator.pushReplacementNamed(
                    context,
                    RouteNames.ReconnectionScreen,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/core/theme/background_effect.dart';
import 'package:playniya_app/presentation/kyc/pan_incorrect_otp_screen.dart';
import '../../../../../core/theme/app_colors.dart';
import 'package:playniya_app/shared/widgets/common_button.dart';

class PanVerifiedScreen extends StatelessWidget {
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
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'pan_verify_successfully'.tr(),
                      style: TextStyle(
                        color:AppColors.whiteColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        fontFamily: "Poppins",
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 30),
                    Icon(
                      Icons.check_circle_outline,
                      color: AppColors.green,
                      size: 109,
                    ),   CommonButtons(text: 'submit_verification'.tr(),onPressed: (){
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => PanIncorrectOTPScreen()),
                      );

                    },
                      borderRadius: BorderRadius.circular(25),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

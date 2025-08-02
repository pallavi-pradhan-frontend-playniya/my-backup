import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/core/theme/background_effect.dart';
import 'package:playniya_app/core/theme/app_colors.dart';
import 'package:playniya_app/shared/widgets/common_pin_code.dart';

class PanIncorrectOTPScreen extends StatelessWidget {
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
                 Text(
                    'verify_pan_with_OTP'.tr(),
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 60),
                   Text(
                    'otp_incorrect'.tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.red,
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 60),
                  CommonPinCodeField(
                    onCompleted: (code) {
                      print("Code entered: $code");
                    },
                    onChanged: (val) {

                    },
                    fieldHeight: 70,
                    fieldWidth: 70,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Text(
                        "didn’t receive the OTP?".tr(),
                        style: TextStyle(color: Colors.white70),
                      ),
                      TextButton(
                        onPressed: () {
                          // Resend OTP action
                        },
                        child: Text(
                            "resend_otp".tr(),
                          style: TextStyle(color: AppColors.primaryBorder),
                        ),
                      ),
                    ],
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

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/core/theme/background_effect.dart';
import 'package:playniya_app/presentation/kyc/verification_failed.dart';

import 'package:playniya_app/shared/widgets/common_button.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../shared/widgets/common_pin_code.dart';
import 'incorrect_otp_screen.dart';


class VerifyOTP extends StatelessWidget {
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
                   'verify_Aadhaar_with_OTP'.tr(),
                    style: const TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 60),
                  Text(
                    'otp_send_message'.tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 60),
                  CommonPinCodeField(
                    onCompleted: (code) {
                      print("Code entered: $code");
                    },
                    onChanged: (val) {},
                    fieldHeight: 70,
                    fieldWidth: 70,
                  ),

                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'didn’t receive the OTP?'.tr(),
                        style: TextStyle(color: Colors.white70),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VerificationFailedScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'resend_otp'.tr(),
                          style: TextStyle(color: AppColors.primaryBorder),
                        ),
                      ),
                    ],
                  ),
                  CommonButtons(
                    text: "next".tr(),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => IncorrectOTPScreen()
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(10),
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

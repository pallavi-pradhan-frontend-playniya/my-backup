import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/core/theme/background_effect.dart';
import 'package:playniya_app/presentation/kyc/pan_verification_failed.dart';
import 'package:playniya_app/presentation/kyc/pan_verified.dart';
import 'package:playniya_app/core/theme/app_colors.dart';
import 'package:playniya_app/shared/widgets/common_button.dart';
import 'package:playniya_app/shared/widgets/common_pin_code.dart';

class PanVerifyOTP extends StatelessWidget {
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
                    "verify_pan_with_OTP".tr(), // localized
                    style: const TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 60),
                  Text(
                    "otp_send_message".tr(), // localized
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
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
                        "didn’t receive the OTP?".tr(), // localized
                        style: const TextStyle(color: Colors.white70),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => PanVerificationFailedScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "resend_otp".tr(), // localized
                          style: const TextStyle(
                            color: AppColors.primaryBorder,
                          ),
                        ),
                      ),
                    ],
                  ),
                  CommonButtons(
                    text: "next".tr(), // localized
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PanVerifiedScreen(),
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

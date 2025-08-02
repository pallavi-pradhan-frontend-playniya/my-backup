import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/core/theme/app_colors.dart';
import 'package:playniya_app/core/theme/background_effect.dart';
import 'package:playniya_app/presentation/kyc/pan_verify_otp_screen.dart';
import 'package:playniya_app/shared/widgets/common_button.dart';

import '../../shared/widgets/common_textfield.dart';

class PanVerificationScreen extends StatelessWidget {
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
                    "enter_pan_details".tr(), // localized key
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                      fontFamily: "Poppins",
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 30),

                  Column(
                    children: [
                      CommonTextField(
                        textAlign: TextAlign.center,
                        borderRadius: 10,
                        hintText: "enter_name_pan".tr(), // localized key
                        fontSize: 17,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z\s]*$')),
                        ],
                      ),
                      const SizedBox(height: 20),

                      CommonTextField(
                        textAlign: TextAlign.center,
                        borderRadius: 10,
                        hintText: "enter_pan_number".tr(), // localized key
                        keyboardType: TextInputType.number,
                        fontSize: 17,
                        maxLength: 10,
                        onChanged: (value) {
                          if (value.length > 10) return;
                        },
                      ),
                    ],
                  ),

                  SizedBox(height: 50),

                  CommonButtons(
                    text: 'submit_verification'.tr(), // localized key
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => PanVerifyOTP()),
                      );
                    },
                    borderRadius: BorderRadius.circular(25),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

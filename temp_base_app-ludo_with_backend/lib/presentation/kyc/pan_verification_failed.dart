import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/core/theme/background_effect.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/common_button.dart';
import 'kyc_screen.dart';

class PanVerificationFailedScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          BackgroundEffect(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 24),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'pan_verify_failed'.tr(),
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
                      Icons.cancel_outlined,
                      color:AppColors.red,
                      size: 109,
                    ),
                    CommonButtons(text:  'submit_verification'.tr(),onPressed: (){
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => KYCVerificationScreen()),
                      );

                    },borderRadius: BorderRadius.circular(25),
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

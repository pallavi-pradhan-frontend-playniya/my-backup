import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/presentation/kyc/verify_otp.dart';
import 'package:playniya_app/shared/widgets/common_button.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/background_effect.dart';
import '../../shared/widgets/common_textfield.dart';

class AddAadhaarScreen extends StatefulWidget {
   AddAadhaarScreen({super.key});
  @override
  State<AddAadhaarScreen> createState() => _AddAadhaarScreenState();
}

class _AddAadhaarScreenState extends State<AddAadhaarScreen> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          BackgroundEffect(),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 100,
              ),
              child: Column(mainAxisAlignment: MainAxisAlignment.spaceAround,
               // mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "info2Title".tr(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      color: AppColors.whiteColor,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 150),
                  CommonTextField(fontSize: 24,
                    hintText: "XXXX  XXXX  XXXX",
                    keyboardType: TextInputType.number,
                    maxLength: 12,
                    textAlign: TextAlign.center,borderRadius: 100,
                  ),

                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Checkbox(
                        value: isChecked,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value ?? false;
                          });
                        } ,
                        side: const BorderSide(color: AppColors.whiteColor),
                        checkColor: AppColors.whiteColor,

                      ),SizedBox(width: 5,),
                      Text(
                        "alert_age_message".tr(), // localized string
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                    ],
                  ),
                  const SizedBox(height: 80),
                  CommonButtons(text: "proceed".tr(),onPressed: (){
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) =>VerifyOTP()),
                );
              },
                borderRadius: BorderRadius.circular(10),)
                ]
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:playniya_app/core/theme/app_background_color.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/background_effect.dart';
import 'add_aadhar_page.dart';
import 'manual_verification1_screen.dart';

class OtpVerification extends StatelessWidget {
  const OtpVerification({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> title = [
      'info1Title'.tr(),
      'info2Title'.tr(),
      //"Verify With OTP",
      'info3Title'.tr(),
    ];
    final List<String> subtitle = <String>[
      "\n", // Extra space added via newline
      'info2Subtitle'.tr(),
      //"mobile no. should be linked with aadhar",
      'info3Subtitle'.tr(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          BackgroundEffect(),
          Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                AppBar(
                  leading: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.whiteColor,
                    ),
                  ),
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                ),
                const SizedBox(height: 30),
                Text(
                  'verify_kyc_pan'.tr(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    color: AppColors.whiteColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                Expanded(
                  child: ListView.separated(
                    itemCount: title.length + 1,
                    separatorBuilder: (context, index) {
                      return const Divider(color: AppColors.whiteColor);
                    },
                    itemBuilder: (context, index) {
                      if (index == title.length) {
                        return const SizedBox();
                      }
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.0,
                          vertical: (index == 0 || index == 1) ? 50 : 15,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color:
                                index == 0
                                    ? Colors.transparent
                                    : AppColors.whiteColor,
                            border:
                                index == 0
                                    ? Border.all(color: AppColors.whiteColor)
                                    : null,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: InkWell(
                            onTap: () {
                              if (index == 1) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AddAadhaarScreen(),
                                  ),
                                );
                              } else if (index == 2) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ManualKYCVerification(),
                                  ),
                                );
                              }
                            },

                            child: ListTile(
                              leading:
                                  index == 0
                                      ? null
                                      : Icon(
                                        Icons.check_circle,
                                        color:
                                            index == 1
                                                ? AppColors.green
                                                : Colors.grey,
                                        size: 30,
                                      ),
                              title: Text(
                                title[index],
                                style: TextStyle(
                                  fontSize: index == 0 ? 16 : 18,
                                  color:
                                      index == 0
                                          ? AppColors.whiteColor
                                          : index == 1
                                          ? AppColors.green
                                          : Colors.grey,
                                ),
                              ),
                              subtitle: Text(
                                subtitle[index],
                                style: TextStyle(
                                  fontSize: 11,
                                  color:
                                      index == 0
                                          ? AppColors.whiteColor
                                          : index == 1
                                          ? AppColors.green
                                          : Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

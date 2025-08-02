
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:playniya_app/shared/widgets/match_custom_button.dart';
import 'package:playniya_app/routes/route_names.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/custom_text.dart';


class IPhone9Screen extends StatelessWidget {
  const IPhone9Screen({super.key});

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('select_language'.tr()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text('English'),
                onTap: () async {
                  await context.setLocale(const Locale('en'),);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                title: Text('हिंदी'),
                onTap: () async {
                  await context.setLocale(const Locale('hi'));
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('tetris'.tr(),style: TextStyle(color: AppColors.whiteColor),),
        backgroundColor: AppColors.containerColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.language,color: AppColors.whiteColor,),
            onPressed: () => _showLanguageDialog(context),
          ),
        ],
      ),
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
                    CustomText(
                      text: 'tetris'.tr(),
                      fontSize: 24,
                      color: AppColors.whiteColor,
                    ),
                    const SizedBox(height: 30),
                    Image.asset(
                      "assets/Images/gamestart.png",
                      fit: BoxFit.fill,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              MatchCustomButton(
                text: 'start'.tr(),
                bgColor: AppColors.tetrisgreen,
                textColor: AppColors.whiteColor,
                onTap: () {
                  Navigator.pushReplacementNamed(
                    context,
                    RouteNames.IPhone13Screen,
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

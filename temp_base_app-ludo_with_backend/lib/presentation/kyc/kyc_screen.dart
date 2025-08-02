import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:playniya_app/core/theme/app_background_color.dart';
import 'package:playniya_app/core/theme/background_effect.dart';
import 'package:playniya_app/presentation/kyc/pan_verification.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../routes/app_routes.dart';
import '../../../../../routes/route_names.dart';
import 'otp_verification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('hi')],
      path: 'lib/l10n',
      fallbackLocale: const Locale('en'),
      child: const MatchApp(),
    ),
  );
}

class MatchApp extends StatelessWidget {
  const MatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Match Making',
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      initialRoute: RouteNames.kycPage,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}

class KYCVerificationScreen extends StatelessWidget {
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
                  await context.setLocale(const Locale('en'));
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
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          BackgroundEffect(),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  leading: IconButton(
                    icon: Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ), actions: [
                  IconButton(
                    icon: const Icon(Icons.language, color: AppColors.whiteColor),
                    onPressed: () => _showLanguageDialog(context),
                  ),
                ],
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OtpVerification(),
                      ),
                    );
                  },
                  child: Container(
                    width: width * 0.90,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'verify_kyc_pan'.tr(),
                          style: TextStyle(color: Colors.white, fontSize: 19),
                          textAlign: TextAlign.start,
                        ),
                        Text(
                            'verify_kyc_pan'.tr(),
                          style: TextStyle(color: Colors.white, fontSize: 15),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 40),
                Divider(color: Colors.white, thickness: 0.5),
                SizedBox(height: 20),
                buildVerificationTile("email_id".tr(), true),
                buildVerificationTile(
                  "mobile_verify".tr(),
                  false,
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OtpVerification(),
                      ),
                    );
                  },
                  child: buildVerificationTile(
                    "kyc_verify".tr(),
                    false,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PanVerificationScreen(),
                      ),
                    );
                  },
                  child: buildVerificationTile(
                    "kyc_verify".tr(),
                    false,
                  ),
                ),
                SizedBox(height: 20),
                Divider(color: Colors.white, thickness: 0.5),
                SizedBox(height: 20),
                buildSupportText(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildVerificationTile(String title, bool isVerified,) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
      child: Container(
         padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isVerified ? Color(0xFF1F1D36) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isVerified ? Colors.white : Colors.black,
                ),
              ),
            ),
            Icon(
              Icons.check_circle_outline_rounded,
              color: isVerified ? Colors.green : Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSupportText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
        'support_info'.tr(),
          style: TextStyle(
            color: Colors.grey,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "contact_us".tr(),
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
            ),
            Text(
              " here".tr(),
              style: TextStyle(color: Color(0xFF418996), fontSize: 15),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/screens/Carousel/widgets/custom_card_slider.dart';
import '../../../core/features/auth/presentation/pages/login_screen.dart';
import '../../../core/theme/app_background_colors.dart';
import '../../utils/size_config.dart';
import 'languageSelector.dart';

class CarouselScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // Initialize SizeConfig

    return Scaffold(
      body: Stack(
        children: [
          BackgroundEffect(),

          /// Language Selector
          Positioned(
            right: SizeConfig.getWidth(30),
            top: SizeConfig.getHeight(50),
            child: LanguageSelector(),
          ),

          /// Main scrollable content
          Padding(
            padding: EdgeInsets.only(top: SizeConfig.getHeight(105)),
            child: SingleChildScrollView(
              child: Center(
                child: Column(
                  children: [
                    _buildTitle(),
                    SizedBox(height: SizeConfig.getHeight(40)),
                    CustomCardSlider(),
                    SizedBox(height: SizeConfig.getHeight(50)),
                    _buildLoginButton(context),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(right: SizeConfig.getWidth(50)),
          child: Text(
            'welcome'.tr(),
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Mulish',
              fontSize: SizeConfig.getWidth(31),
              fontWeight: FontWeight.w600,
              letterSpacing: SizeConfig.getWidth(3.1),
              height: 1.26,
            ),
          ),
        ),
        SizedBox(height: SizeConfig.getHeight(10)),
        ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [Colors.white, Color(0xFF418996)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(bounds),
          child: Text(
            'playniya'.tr(),
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: SizeConfig.getWidth(52),
              fontWeight: FontWeight.w900,
              letterSpacing: SizeConfig.getWidth(5.2),
              height: 0.80,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
              (route) => false,
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF418996),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        minimumSize: Size(SizeConfig.getWidth(215), SizeConfig.getHeight(47)),
      ),
      child: Text(
        'login/signup'.tr(),
        style: TextStyle(
          color: Colors.white,
          fontFamily: 'Inter',
          fontSize: SizeConfig.getWidth(16),
          fontWeight: FontWeight.w800,
          letterSpacing: SizeConfig.getWidth(1.12),
        ),
      ),
    );
  }
}

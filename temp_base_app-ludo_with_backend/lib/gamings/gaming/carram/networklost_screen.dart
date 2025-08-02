import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'carrom_losser_screen.dart';
import 'common_carrom_button.dart';

class ConnectionLostScreen extends StatelessWidget {
  const ConnectionLostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/Images/backgroundimage.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Container(
            height: MediaQuery.of(context).size.height / 3,
            width: MediaQuery.of(context).size.width / 1.3,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.wifi_off,
                  size: 100,
                  color: AppColors.background,
                ),
                const SizedBox(height: 16),
                const Text(
                  "OOPS,\\nConnection Lost",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 24,
                    color: Colors.black,
                    fontFamily: 'MyCustomFont2',
                    shadows: [
                      Shadow(
                        offset: Offset(1, 1),
                        color: Colors.black12,
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ).tr(),
                const SizedBox(height: 20),
                CommonCarramButton(
                  fontSize: 18,
                  text: ("try_again").tr(),
                  fontFamily: 'MyCustomFont2',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BetterNextTimeScreen(),
                      ),
                    );
                  },

                  width: MediaQuery.of(context).size.width / 3,
                  height: MediaQuery.of(context).size.height / 20,
                  backgroundColor: AppColors.lightbrown,
                  borderColor: AppColors.whiteColor,
                  borderRadius: 50,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

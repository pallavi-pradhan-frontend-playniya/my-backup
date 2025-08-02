import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'common_carrom_button.dart';
import 'networklost_screen.dart';



class WinnerScreen extends StatelessWidget {
  const WinnerScreen({super.key, required int points});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Images/backgroundimage.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  margin: EdgeInsets.all(1),
                  decoration: BoxDecoration(
                    color: AppColors.brown,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.whiteColor, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.tealAccent.withOpacity(0.3),
                        blurRadius: 10,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.menu,
                    color:AppColors.whiteColor,
                    size: 40,
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height / 3,
                      width: MediaQuery.of(context).size.width / 1.3,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.deepbrown,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.lightbrown,
                          width: 3,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "🏆Congratulations🏆",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 24,
                              color:AppColors.whiteColor,
                              fontFamily: 'MyCustomFont2',
                              fontWeight: FontWeight.w400,
                              letterSpacing: 1,

                              shadows: [
                                Shadow(
                                  blurRadius: 2,
                                  color: Colors.black,
                                  offset: Offset(1, 1),
                                ),
                              ],
                            ),
                          ).tr(),
                          const SizedBox(height: 12),
                          Container(
                            height:  MediaQuery.of(context).size.height/8,
                            width:  MediaQuery.of(context).size.height/5,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              image: DecorationImage(
                                image: AssetImage('assets/Images/carrompro.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    CommonCarramButton(
                      fontSize: 25,
                      text: ("try_again").tr(),
                      fontFamily: 'MyCustomFont2',
                      onPressed: () {},

                      width: MediaQuery.of(context).size.width / 2,
                      height: MediaQuery.of(context).size.height / 15,
                      backgroundColor: AppColors.lightbrown,
                      borderColor: AppColors.whiteColor,
                      borderRadius: 50,
                    ),
                    const SizedBox(height: 16),
                    CommonCarramButton(
                      fontSize: 18,
                      text:( "back").tr(),
                      fontFamily: 'MyCustomFont2',
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ConnectionLostScreen(),
                            ));
                      },

                      width: MediaQuery.of(context).size.width / 4,
                      height: MediaQuery.of(context).size.height / 20,
                      backgroundColor: AppColors.whiteColor,
                      textColor: AppColors.background,
                      borderColor: AppColors.background,
                      borderRadius: 50,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'carrom_game_screen.dart';
import 'common_carrom_button.dart';

List<String> gridItems = ['Entry', 'Win', '₹10', '₹18'];

class MultiplayerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/Images/backgroundimage.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height / 15,
                      width: MediaQuery.of(context).size.height / 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        image: DecorationImage(
                          image: AssetImage('assets/Images/carrompro.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: AppColors.brown,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColors.whiteColor,
                          width: 2,
                        ),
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
                        color: AppColors.whiteColor,
                        size: 40,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Text(
                  'online_multiPlayer',
                  style: TextStyle(
                    fontSize: 24,
                    color: AppColors.whiteColor,
                    fontFamily: 'MyCustomFont2',
                    fontWeight: FontWeight.w400,
                    letterSpacing: 1,
                  ),
                ).tr(),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.whiteColor),
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.deepbrown,
                    ),
                    child: Table(
                      border: TableBorder.all(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      children: [
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              alignment: Alignment.center,
                              child:
                                  Text(
                                    'entry',
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: AppColors.whiteColor,
                                      fontFamily: 'MyCustomFont2',
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: 1,
                                    ),
                                  ).tr(),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              alignment: Alignment.center,
                              child:
                                  Text(
                                    'win',
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: AppColors.whiteColor,
                                      fontFamily: 'MyCustomFont2',
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: 1,
                                    ),
                                  ).tr(),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              alignment: Alignment.center,
                              child: Text(
                                '₹10',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.whiteColor,
                                  fontFamily: 'MyCustomFont2',
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              alignment: Alignment.center,
                              child: Text(
                                '₹18',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: AppColors.whiteColor,
                                  fontFamily: 'MyCustomFont2',
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height / 15,
                      width: MediaQuery.of(context).size.height / 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        image: DecorationImage(
                          image: AssetImage('assets/Images/carrompro.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child:
                          Text(
                            'vs',
                            style: TextStyle(
                              fontSize: 24,
                              color: AppColors.whiteColor,
                              fontFamily: 'MyCustomFont2',
                              fontWeight: FontWeight.w400,
                              letterSpacing: 1,
                            ),
                          ).tr(),
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height / 15,
                      width: MediaQuery.of(context).size.height / 10,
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
                SizedBox(height: 40),
                CommonCarramButton(
                  fontSize: 18,
                  text: "searching_for_players".tr(),
                  fontFamily: 'MyCustomFont2',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CarromGameScreen(),
                      ),
                    );
                  },
                  width: MediaQuery.of(context).size.width / 1.5,
                  height: MediaQuery.of(context).size.height / 15,
                  backgroundColor: AppColors.brown,
                  borderColor: AppColors.whiteColor,
                  borderRadius: 10,
                ),
                SizedBox(height: 40),
                Icon(Icons.volume_off, color: Colors.white, size: 42),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

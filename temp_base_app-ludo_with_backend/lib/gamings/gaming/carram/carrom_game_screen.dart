import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../tetris/presentation/winner_screen.dart';
import 'carrom_starting_screen.dart';
import 'common_carrom_button.dart';

class CarromGameScreen extends StatelessWidget {
  const CarromGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Images/backgroundimage.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
             SizedBox(height: 20),

            /// 🔼 Top Players Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildPlayerColumn(
                    context,
                    'assets/Images/carrompro.png',
                    '50 points',
                    '00:30',true
                  ),
                  Column(
                    children: [
                      Text(
                        'game_time'.tr(),
                        style:  TextStyle(
                          fontSize: 24,
                          color: AppColors.whiteColor,
                          fontFamily: "MyCustomFont2",
                          shadows: [
                            Shadow(
                              offset: Offset(1, 1),
                              blurRadius: 2,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '03:00',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'MyCustomFont2',
                          color: AppColors.whiteColor,
                          shadows: [
                            Shadow(
                              offset: Offset(1, 1),
                              blurRadius: 2,
                              color: AppColors.background)
                          ],
                        ),
                      )
                    ],
                  ),
                  _buildPlayerColumn(
                    context,
                    'assets/Images/carrompro.png',
                    '50 points',
                    "   ",true
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔇 Volume Icon
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.only(right: width * 0.08),
                child: Icon(Icons.volume_off, color:AppColors.whiteColor, size: 42),
              ),
            ),

            const SizedBox(height: 10),

            /// 🟫 Carrom Board Centered
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 18.0, right: 18),
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(child: CarromBoard()),
                  ),
                ),
              ),
            ),
            //SizedBox(height: MediaQuery.of(context).size.height/25,),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: CommonCarramButton(
                text: 'start_the_game'.tr(),
                fontFamily: 'MyCustomFont2',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>WinnerScreen(points: 1000,),
                    ),
                  );
                },
                width: MediaQuery.of(context).size.width / 1.5,
                height: MediaQuery.of(context).size.height / 15,
                backgroundColor: AppColors.brown,
                borderColor: AppColors.whiteColor,
                borderRadius: 10,
              ),
            ),

            /// 🔘 Striker Control Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.15),
              child: Container(
                height: 20,
                width: MediaQuery.of(context).size.width / 1.5,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Container(
                    width: 30,
                    height: 20,
                    decoration: const BoxDecoration(
                      color:AppColors.whiteColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// 🔽 Bottom Players Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildPlayerColumn(
                    context,
                    'assets/Images/carrompro.png',
                    '50 points',
                    '',false
                  ),
                  _buildPlayerColumn(
                    context,
                    'assets/Images/carrompro.png',
                    '50 points',
                    '',false
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }


  Widget _buildPlayerColumn(
      BuildContext context,
      String imagePath,
      String score,
      String? time,
      bool? imageFirst,
      ) {
    final imageWidget = Container(
      width: 83,
      height: 83,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );

    final textWidgets = Column(
      children: [
        Text(
          score,
          style: const TextStyle(
            color:AppColors.tetrisyellow,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        if (time != null && time.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            time,
            style: const TextStyle(
              color: AppColors.tetrisyellow,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
        ],
      ],
    );


    final isImageFirst = imageFirst ?? true;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: isImageFirst
          ? [
        imageWidget,
        const SizedBox(height: 4),
        textWidgets,
      ]
          : [
        textWidgets,
        const SizedBox(height: 4),
        imageWidget,
      ],
    );
  }


}

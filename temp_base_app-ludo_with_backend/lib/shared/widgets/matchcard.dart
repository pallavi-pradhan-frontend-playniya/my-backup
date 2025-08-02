import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/app_colors.dart';

import 'custom_text.dart';


class MatchCard extends StatelessWidget {
  const MatchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height / 8,

            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.containerColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          'entry'.tr(),
                          style: TextStyle(
                            fontFamily: 'MyCustomFont',
                            fontSize: 15,
                            color: AppColors.tetrisyellow,
                            fontWeight: FontWeight.w400,
                            shadows: [
                              Shadow(
                                offset: Offset(1, 1),
                                blurRadius: 2,
                                color: AppColors.background,
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          'win'.tr(),
                          style: TextStyle(
                            fontFamily: 'MyCustomFont',
                            fontSize: 15,
                            color: AppColors.tetrisyellow,
                            fontWeight: FontWeight.w400,
                            shadows: [
                              Shadow(
                                offset: Offset(1, 1),
                                blurRadius: 2,
                                color: AppColors.background,
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '₹',
                                style: TextStyle(
                                  fontFamily: 'MyCustomFont',
                                  fontSize: 25, //
                                  color: AppColors.tetrisyellow,
                                  fontWeight: FontWeight.w400,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(1, 1),
                                      blurRadius: 2,
                                      color: AppColors.background,
                                    ),
                                  ],
                                ),
                              ),
                              TextSpan(
                                text: '10',
                                style: TextStyle(
                                  fontFamily: 'MyCustomFont',
                                  fontSize: 15,
                                  color: AppColors.tetrisyellow,
                                  fontWeight: FontWeight.w400,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(1, 1),
                                      blurRadius: 2,
                                      color: AppColors.background,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),

                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '₹',
                                style: TextStyle(
                                  fontFamily: 'MyCustomFont',
                                  fontSize: 25,
                                  color: AppColors.tetrisyellow,
                                  fontWeight: FontWeight.w400,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(1, 1),
                                      blurRadius: 2,
                                      color: AppColors.background,
                                    ),
                                  ],
                                ),
                              ),
                              TextSpan(
                                text: '18',
                                style: TextStyle(
                                  fontFamily: 'MyCustomFont',
                                  fontSize: 15,
                                  color: AppColors.tetrisyellow,
                                  fontWeight: FontWeight.w400,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(1, 1),
                                      blurRadius: 2,
                                      color: AppColors.background,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        )

                      ],
                    ),
                  ],
                ),

              ],
            ),
          ),
          SizedBox(height: 50),
          Container(
            height: MediaQuery.of(context).size.height / 3,

            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.containerColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Center(
                  //   child: Text(
                  //     'Match Making...',
                  //     style: TextStyle(
                  //       fontFamily: 'MyCustomFont',
                  //       fontSize: 15,
                  //       color: AppColors.tetrisyellow,
                  //       fontWeight: FontWeight.w400,
                  //       shadows: [
                  //         Shadow(
                  //           offset: Offset(1, 1),
                  //           blurRadius: 2,
                  //           color: AppColors.background,
                  //         ),
                  //       ],
                  //     ),
                  //     textAlign: TextAlign.center,
                  //   ),
                  // ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Image.asset("assets/Images/profile.png"),
                      Text(
                        'vs'.tr(),
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                          color: AppColors.whiteColor,
                          fontFamily: "MyCustomFont",
                          shadows: [
                            Shadow(
                              offset: Offset(1, 2),
                              blurRadius: 2,
                              color: AppColors.background,
                            ),
                          ],
                        ),
                      ),
                      Image.asset("assets/Images/profile.png"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MatchResultCard extends StatelessWidget {
  final Size size;
  final int points;
  final bool isWinner;

  const MatchResultCard({
    super.key,
    required this.size,
    required this.isWinner,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height / 3,

      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.containerColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: CustomText(
              text: isWinner == false ? 'better_luck_next_time'.tr() : 'winner'.tr(),
              fontSize: isWinner == false ? 20 : 30,
              color:
                  isWinner == false
                      ? Color(0xFFFF5353)
                      : AppColors.tetrisyellow,
            ),
          ),
          const SizedBox(height: 25),
          CustomText(
            text: '$points POINTS',
            fontSize: 30,
            color:
                isWinner == false
                    ? AppColors.whiteColor
                    : AppColors.tetrisyellow,
          ),
          const SizedBox(height: 20),
          Image.asset("assets/Images/profile.png"),
        ],
      ),
    );
  }
}
class Tetromino {
  List<Point<int>> shape;
  int x;
  int y;
  Color color;

  Tetromino(this.shape, this.color) : x = 3, y = 0;

  void rotate({bool reverse = false}) {
    shape = shape.map((p) => reverse ? Point(p.y, -p.x) : Point(-p.y, p.x)).toList();
  }static Tetromino random() {
    final shapes = [
      [Point(0, 0), Point(1, 0), Point(2, 0), Point(3, 0)], // I
      [Point(0, 0), Point(1, 0), Point(0, 1), Point(1, 1)], // O
      [Point(1, 0), Point(0, 1), Point(1, 1), Point(2, 1)], // T
      [Point(0, 1), Point(1, 1), Point(1, 0), Point(2, 0)], // S
    ];

    final colors = [
     AppColors.tetrisred,     // I
      AppColors.yellow,  // O
      AppColors.tetrisblue,   // T
      AppColors.tetrisgreen,  // S
    ];

    int index = Random().nextInt(shapes.length);
    return Tetromino(shapes[index], colors[index]);
  }


}
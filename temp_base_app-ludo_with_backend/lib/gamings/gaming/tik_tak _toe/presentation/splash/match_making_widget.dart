import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';


class ProfileWidget extends StatefulWidget {
  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _searchingAnimation;

  final List<String> _searchingProfiles = [
    'assets/Images/pro2.png',
    'assets/Images/pro3.png',
    'assets/Images/pro3.png',

  ];
  int _currentProfileIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _searchingAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);

    Timer.periodic(Duration(seconds: 2), (timer) {
      if (!mounted) return;
      setState(() {
        _currentProfileIndex = (_currentProfileIndex + 1) % _searchingProfiles.length;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget playerCard(String name, String imageUrl) {
    return Column(
      children: [
        Container(
          child: Image.asset(imageUrl),
        ),

        SizedBox(height: 8),
        Text(name, style: TextStyle(color:  AppColors.whiteColor)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
   // final height = MediaQuery.of(context).size.height;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Text('online_multiPlayer'.tr(), style: TextStyle(color:  AppColors.whiteColor, fontSize: 20)),
        SizedBox(height: 16),
        Container(
          width: width / 1.2,
          height: width / 9,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  color: Color(0xFFD2D906),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Entry'.tr(), style: const TextStyle(fontSize: 18)),
                      const Text('₹10', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  color: AppColors.buttonColor,
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:  [
                      Text('Win'.tr(), style: TextStyle(fontSize: 18)),
                      Text('₹18', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 50),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            playerCard("PlayerXD1234", "assets/Images/pro1.png"),
            AnimatedBuilder(
              animation: _searchingAnimation,
              builder: (context, child) {
                return playerCard("Searching".tr(), _searchingProfiles[_currentProfileIndex]);
              },
            ),
          ],
        ),
        SizedBox(height: 40),
        Text(
          'WAITING FOR YOUR OPPONENT'.tr(),
          style: TextStyle(color: AppColors.whiteColor, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

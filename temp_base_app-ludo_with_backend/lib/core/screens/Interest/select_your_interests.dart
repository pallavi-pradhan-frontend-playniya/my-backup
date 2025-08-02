import 'package:flutter/material.dart';
import '../../../core/theme/background_image_effect.dart';
import 'fantasy_sports.dart';
import 'gaming_challenges_card.dart';
import 'opinion_based_gaming.dart';

class SelectYourInterests extends StatefulWidget {
  const SelectYourInterests({super.key});

  @override
  State<SelectYourInterests> createState() => _SelectYourInterestsState();
}

class _SelectYourInterestsState extends State<SelectYourInterests> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pageList = [
      FantasySports(),
      const GamingChallengesCard(),
      OpinionBasedGaming(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          const BackgroundImageEffect(),
          Center(
            child: SingleChildScrollView(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.90,
                child: Column(
                  children: [
                    Expanded(
                      child: PageView(
                        scrollDirection: Axis.vertical,
                        controller: _pageController,
                        onPageChanged: _onPageChanged,
                        children: pageList,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          pageList.length,
                              (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(
                                _currentPage == index ? 1.0 : 0.3,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

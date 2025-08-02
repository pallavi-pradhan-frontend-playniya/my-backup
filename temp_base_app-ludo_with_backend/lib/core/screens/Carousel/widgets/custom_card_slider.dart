import 'dart:async';
import 'package:flutter/material.dart';
import 'package:playniya_app/shared/widgets/custom_cards.dart';
import '../../../utils/size_config.dart';
import '../expertOpinions.dart';
import '../fantasy_sports.dart';
import '../leaderboardRewards.dart';
import '../realTimeInsights.dart';

class CustomCardSlider extends StatefulWidget {
  @override
  _CustomCardSliderState createState() => _CustomCardSliderState();
}

class _CustomCardSliderState extends State<CustomCardSlider> {
  late PageController _pageController;
  int _currentPage = 1;
  Timer? _timer;

  final List<Widget> _originalPages = [
    FantasySports(),
    ExpertOpinionsText(),
    LeaderboardRewardsText(),
    RealTimeInsightsText(),
  ];

  late final List<Widget> _pages = [
    _originalPages.last,
    ..._originalPages,
    _originalPages.first,
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.75,
      initialPage: _currentPage,
    );
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_pageController.hasClients) {
        _currentPage++;
        _pageController.animateToPage(
          _currentPage,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );

        if (_currentPage == _pages.length - 1) {
          Future.delayed(Duration(milliseconds: 600), () {
            if (_pageController.hasClients) {
              _pageController.jumpToPage(1);
              setState(() {
                _currentPage = 1;
              });
            }
          });
        }
      }
    });
  }

  void _resetAutoScroll() {
    _timer?.cancel();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: SizeConfig.getHeight(400),
          child: GestureDetector(
            onPanDown: (_) {
              // User ne finger rakha
              _timer?.cancel();
            },
            onPanCancel: () {
              // Gesture cancel ho gaya
              _startAutoScroll();
            },
            onPanEnd: (_) {
              // User ne finger uthaya
              _startAutoScroll();
            },
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              physics: PageScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });

                if (_currentPage == _pages.length - 1) {
                  Future.delayed(Duration(milliseconds: 300), () {
                    if (_pageController.hasClients) {
                      _pageController.jumpToPage(1);
                      setState(() {
                        _currentPage = 1;
                      });
                    }
                  });
                } else if (_currentPage == 0) {
                  Future.delayed(Duration(milliseconds: 300), () {
                    if (_pageController.hasClients) {
                      _pageController.jumpToPage(_originalPages.length);
                      setState(() {
                        _currentPage = _originalPages.length;
                      });
                    }
                  });
                }
              },
              itemBuilder: (context, index) {
                double scale = (_currentPage == index) ? 1.0 : 0.85;
                return Transform.scale(
                  scale: scale,
                  child: CustomCard(child: _pages[index]),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

}


import 'package:flutter/cupertino.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../gamings/gaming/data/service/home_data_service.dart';
import '../gamings/gaming/data/service/models/game_home_screen_model.dart';



class TodaySpecialSlider extends StatefulWidget {
  const TodaySpecialSlider({super.key});

  @override
  State<TodaySpecialSlider> createState() => _TodaySpecialSliderState();
}

class _TodaySpecialSliderState extends State<TodaySpecialSlider> {
  List<TodaySpecial> todaySpecials = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTodaySpecials();
  }

  Future<void> loadTodaySpecials() async {
       try {
         final homeData = await HomeDataService().fetchHomeData();
          if (mounted) {
            setState(() {
              todaySpecials = homeData?.data.todaySpecials ?? [];
            });
          }
        } finally {
          if (mounted) setState(() => isLoading = false);
        }
  }

  @override
  Widget build(BuildContext context) {
    return isLoading ? _buildShimmer() : _buildSlider();
  }

  Widget _buildShimmer() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: SizedBox(
        height: 100,
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade800,
          highlightColor: Colors.grey.shade600,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (_, __) => Container(
              width: MediaQuery.of(context).size.width * 0.8,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              // decoration: BoxDecoration(
              //   borderRadius: BorderRadius.circular(12),
              // ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlider() {
    return CarouselSlider(
      options: CarouselOptions(
        height: 130,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.95,
      ),
      items: todaySpecials.map((item) {
        return Builder(
          builder: (context) => Container(
            margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(item.bgImage),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        );
      }).toList(),
    );
  }
}

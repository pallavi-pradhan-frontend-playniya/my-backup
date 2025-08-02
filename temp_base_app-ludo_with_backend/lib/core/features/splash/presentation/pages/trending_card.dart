import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../gamings/gaming/data/service/home_data_service.dart';
import '../../../../../gamings/gaming/data/service/models/game_home_screen_model.dart';

class TrendingCardSlider extends StatefulWidget {
  const TrendingCardSlider({super.key});

  @override
  State<TrendingCardSlider> createState() => _TrendingCardSliderState();
}

class _TrendingCardSliderState extends State<TrendingCardSlider> {
  final PageController _pageController = PageController(initialPage: 1000);
  List<Corousel> _corouselList = [];
  Timer? _autoSlideTimer;
  Timer? _interactionDelayTimer;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchCarouselData();
    _startAutoSlide();
  }

  Future<void> _fetchCarouselData() async {
    try {
      final dataService = HomeDataService();
      final homeData = await dataService.fetchHomeData();

      if (homeData != null) {
        setState(() {
          _corouselList = homeData.data.corousels;
        });
      }
    } catch (e) {
      debugPrint('Error fetching carousel data: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _startAutoSlide() {
    _autoSlideTimer?.cancel();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _stopAutoSlide() {
    _autoSlideTimer?.cancel();
  }

  void _restartAutoSlideWithDelay() {
    _stopAutoSlide();
    _interactionDelayTimer?.cancel();
    _interactionDelayTimer = Timer(const Duration(seconds: 3), () {
      _startAutoSlide();
    });
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _interactionDelayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 184,
      child: _isLoading
          ? ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) => const Padding(
          padding: EdgeInsets.only(right: 16.0),
          child: TrendingCardShimmer(),
        ),
      )
          : _corouselList.isEmpty
          ? const Center(
        child: Text(
          'No trending items found',
          style: TextStyle(fontSize: 16),
        ),
      )
          : GestureDetector(
        onPanDown: (_) => _stopAutoSlide(),
        onPanEnd: (_) => _restartAutoSlideWithDelay(),
        onPanCancel: () => _restartAutoSlideWithDelay(),
        child: PageView.builder(
          controller: _pageController,
          itemCount: 1000000, // simulate infinite loop
          itemBuilder: (context, index) {
            final actualIndex = index % _corouselList.length;
            final carouselItem = _corouselList[actualIndex];
            return TrendingCard(
              title: carouselItem.title,
              description: carouselItem.description,
              imageUrl: carouselItem.bgImage,
              buttonText: "EXPLORE",
            );
          },
        ),
      ),
    );
  }
}

class TrendingCard extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final String buttonText;

  const TrendingCard({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.buttonText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        width: 345,
        height: 152,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade600,
              offset: const Offset(2, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(color: Colors.black87, fontSize: 12),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  // TODO: implement action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(buttonText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TrendingCardShimmer extends StatelessWidget {
  const TrendingCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 345,
      height: 152,
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade700,
        highlightColor: Colors.grey,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade700,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

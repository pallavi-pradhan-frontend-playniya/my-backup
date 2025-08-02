import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playniya_app/presentation/sectionheading.dart';
import 'package:playniya_app/presentation/specialcard.dart';
import 'package:playniya_app/presentation/search.dart';
import 'package:playniya_app/presentation/trustedbypeople.dart';
import '../core/features/auth/presentation/cubit/game_bloc.dart';
import '../core/features/splash/presentation/pages/trending_card.dart';
import '../core/theme/background_image_effect.dart';
import 'costom_card.dart';
import '../gamings/gaming/game_tournament/game_tournaments.dart';
import 'gamerowsection.dart';
import 'greetingsection.dart';

class GameHomePage extends StatefulWidget {
  const GameHomePage({super.key});

  @override
  State<GameHomePage> createState() => _GameHomePageState();
}

class _GameHomePageState extends State<GameHomePage> {
   late final GameBloc _bloc;

   @override
   void initState() {
     super.initState();
     _bloc = GameBloc()..add(LoadGameEvent());
   }

   @override
   void dispose() {
     _bloc.close();
     super.dispose();
   }
  bool _isRefreshing = false;
  int _refreshKey = 0;

  Future<void> _handleRefresh(BuildContext context) async {
    setState(() {
      _isRefreshing = true;
      _refreshKey++; // Force rebuild by changing key
    });

    context.read<GameBloc>().add(LoadGameEvent());

    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _isRefreshing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        backgroundColor: const Color(0xFF151023),
        body: Stack(
          children: [
            const BackgroundImageEffect(),
            SafeArea(
              child: RefreshIndicator(
                color: Colors.white,
                backgroundColor: const Color(0xFF151023),
                onRefresh: () => _handleRefresh(context),
                child: SingleChildScrollView(
                  key: ValueKey(_refreshKey),
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),

                      // Replaced GreetingSection with AnimatedGreetingSection
                      const AnimatedGreetingSection(userName: ''),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: CostomSearchBar(),
                      ),
                      const SizedBox(height: 10),

                      const TrendingCardSlider(),
                      const SectionHeading(title: "Today's Special"),
                      const TodaySpecialSlider(),
                      const SectionHeading(title: "Tournaments"),
                      const TournamentsSpecialSlider(),
                      const HomeScreen(),
                      const SizedBox(height: 16),
                      const CustomHomeTileLayout(),
                      const SizedBox(height: 16),
                      const TrustedByPeople(),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedGreetingSection extends StatefulWidget {
  final String userName;
  const AnimatedGreetingSection({super.key, required this.userName});

  @override
  State<AnimatedGreetingSection> createState() => _AnimatedGreetingSectionState();
}

class _AnimatedGreetingSectionState extends State<AnimatedGreetingSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _opacityAnimation = Tween<double>(
      begin: 1,
      end: 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _scaleAnimation = Tween<double>(
      begin: 1,
      end: 0.7, // shrink to 70% size
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) _controller.forward();
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller.status == AnimationStatus.completed) {
      return const SizedBox.shrink();
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacityAnimation.value,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          ),
        );
      },
      child: GreetingSection(userName: widget.userName),
    );
  }
}

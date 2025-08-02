import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_windowmanager_plus/flutter_windowmanager_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../routes/route_names.dart';
import '../../../../services/version_service.dart';
import '../../../../theme/app_background_colors.dart';
import '../../../../utils/screen_util.dart';
import '../../../auth/presentation/cubit/splash_cubit.dart';
import '../widgets/animated_splash_image.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _animations;
  late final AnimationController _textController;
  late final Animation<double> _textAnimation;

  final List<Map<String, dynamic>> images = [
    {
      'path': 'assets/splace/dollar-symbol (2).png',
      'left': 0.025,
      'top': 0.12,
      'angle': -20.0,
      'delay': 0,
    },
    {
      'path': 'assets/splace/scale.png',
      'left': 0.65,
      'top': 0.25,
      'angle': 10.0,
      'delay': 500,
    },
    {
      'path': 'assets/splace/trophy.png',
      'left': 0.0025,
      'top': 0.58,
      'angle': -20.0,
      'delay': 1000,
    },
    {
      'path': 'assets/splace/group-of-men.png',
      'left': 0.75,
      'top': 0.78,
      'angle': 15.0,
      'delay': 1500,
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _secureScreen();
    _initAnimations();
    _textController.forward();
    _checkVersionAndNavigate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    for (var controller in _controllers) {
      controller.dispose();
    }
    _textController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkVersionAndNavigate();
    }
  }

  Future<void> _secureScreen() async {
    await FlutterWindowManagerPlus.addFlags(FlutterWindowManagerPlus.FLAG_SECURE);
    await FlutterWindowManagerPlus.addFlags(FlutterWindowManagerPlus.FLAG_KEEP_SCREEN_ON);
  }

  void _initAnimations() {
    _controllers = List.generate(images.length, (index) {
      return AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      );
    });

    _animations = List.generate(images.length, (index) {
      return Tween<double>(begin: 0.9, end: 1.1).animate(
        CurvedAnimation(parent: _controllers[index], curve: Curves.easeInOut),
      );
    });

    for (int i = 0; i < images.length; i++) {
      Future.delayed(Duration(milliseconds: images[i]['delay'] as int), () {
        _controllers[i].repeat(reverse: true);
      });
    }

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _textAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeIn));
  }

  Future<void> _checkVersionAndNavigate() async {
    final versionService = VersionService();
    final fetchedVersion = await versionService.fetchVersion();
    const currentAppVersion = 'v1';

    if (fetchedVersion != null && fetchedVersion.version != currentAppVersion) {
      _stopAllAnimations();
      if (mounted) {
        Navigator.pushReplacementNamed(context, RouteNames.UpdateScreen);
      }
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString('selected_language');
      final accessToken = prefs.getString('accessToken');

      context.read<SplashCubit>().startAnimations(() {
        Future.delayed(const Duration(seconds: 1), () {
          _stopAllAnimations();
          if (savedLanguage == null || savedLanguage.isEmpty) {
            Navigator.pushReplacementNamed(context, RouteNames.language);
          } else if (accessToken != null && accessToken.isNotEmpty) {
            Navigator.pushReplacementNamed(context, RouteNames.homepage);
          } else {
            Navigator.pushReplacementNamed(context, RouteNames.login);
          }
        });
      });
    } catch (e) {
      context.read<SplashCubit>().startAnimations(() {
        Future.delayed(const Duration(seconds: 1), () {
          _stopAllAnimations();
          Navigator.pushReplacementNamed(context, RouteNames.language);
        });
      });
    }
  }

  void _stopAllAnimations() {
    for (var controller in _controllers) {
      controller.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final screen = ScreenSize(context);
    final cubitState = context.watch<SplashCubit>().state;

    return Scaffold(
      body: Stack(
        children: [
          const BackgroundEffect(),
          Stack(
            children: images.asMap().entries.map((entry) {
              final i = entry.key;
              final img = entry.value;
              return AnimatedSplashImage(
                imagePath: img['path'],
                left: screen.width * img['left'],
                top: screen.height * img['top'],
                angle: img['angle'],
                animation: cubitState ? null : _animations[i],
              );
            }).toList(),
          ),
          Center(
            child: FadeTransition(
              opacity: _textAnimation,
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 36.3,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.815,
                    fontFamily: 'Arial',
                  ),
                  children: [
                    TextSpan(
                      text: 'P',
                      style: TextStyle(color: Color(0xFF418996)),
                    ),
                    TextSpan(
                      text: 'LAY',
                      style: TextStyle(color: Colors.white),
                    ),
                    TextSpan(
                      text: 'N',
                      style: TextStyle(color: Color(0xFF418996)),
                    ),
                    TextSpan(
                      text: 'IYA',
                      style: TextStyle(color: Colors.white),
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


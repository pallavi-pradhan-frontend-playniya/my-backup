import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/gamings/gaming/carram/player_matchting_screen.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../routes/app_routes.dart';
import '../../../../routes/route_names.dart';
import 'common_carrom_button.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('hi')],
      path: 'lib/l10n',
      fallbackLocale: const Locale('en'),
      child: const MatchApp(),
    ),
  );
}

class MatchApp extends StatelessWidget {
  const MatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Match Making',
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      initialRoute: RouteNames.CarromStartingScreen,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}

class CarromApp extends StatelessWidget {
  const CarromApp({super.key});
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('select_language'.tr()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text('English'),
                onTap: () async {
                  await context.setLocale(const Locale('en'));
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                title: Text('हिंदी'),
                onTap: () async {
                  await context.setLocale(const Locale('hi'));
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'tetris'.tr(),
          style: TextStyle(color: AppColors.whiteColor),
        ),
        backgroundColor: AppColors.containerColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.language, color: AppColors.whiteColor),
            onPressed: () => _showLanguageDialog(context),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/Images/backgroundimage.png',
              fit: BoxFit.cover,
            ),
          ),

          OrientationBuilder(
            builder: (context, orientation) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final isPortrait = orientation == Orientation.portrait;
                  final boardSize =
                      isPortrait
                          ? constraints.maxWidth * 0.9
                          : constraints.maxHeight * 0.8;

                  return Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height:
                                      MediaQuery.of(context).size.height / 15,
                                  width:
                                      MediaQuery.of(context).size.height / 10,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.rectangle,
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/Images/carrompro.png',
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.all(1),
                                  decoration: BoxDecoration(
                                    color: AppColors.brown,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: AppColors.whiteColor,
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.tealAccent.withOpacity(
                                          0.3,
                                        ),
                                        blurRadius: 10,
                                        spreadRadius: 3,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.menu,
                                    color: AppColors.whiteColor,
                                    size: 40,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 100),
                          SizedBox(
                            width: boardSize,
                            height: boardSize,
                            child: const Padding(
                              padding: EdgeInsets.all(18.0),
                              child: Center(
                                child: AspectRatio(
                                  aspectRatio: 1,
                                  child: CarromBoard(),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16.0),
                            child: CommonCarramButton(
                              text: 'start_the_game'.tr(),
                              fontFamily: 'MyCustomFont2',
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MultiplayerScreen(),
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
                          Icon(
                            Icons.volume_off,
                            color: AppColors.whiteColor,
                            size: 42,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class CarromBoard extends StatelessWidget {
  const CarromBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          double boardSize = constraints.maxWidth;

          return Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size.square(boardSize),
                painter: CarromBoardPainter(),
              ),
              Image.asset(
                'assets/Images/CenterDesign.png',
                width: boardSize * 0.162,
                height: boardSize * 0.162,
                fit: BoxFit.fill,
              ),
            ],
          );
        },
      ),
    );
  }
}

class CarromBoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final boardPaint = Paint()..color = const Color(0xFFF8E3B3);
    canvas.drawRect(Offset.zero & size, boardPaint);

    final borderPaint =
        Paint()
          ..color = AppColors.brown!
          ..style = PaintingStyle.stroke
          ..strokeWidth = size.width * 0.04;

    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.015,
        size.width * 0.015,
        size.width - size.width * 0.03,
        size.height - size.width * 0.03,
      ),
      borderPaint,
    );

    final pocketRadius = size.width * 0.028;
    final pocketPaint = Paint()..color = Colors.black;
    final pockets = [
      Offset(18, 18),
      Offset(size.width - 18, 18),
      Offset(18, size.height - 18),
      Offset(size.width - 18, size.height - 18),
    ];
    for (var offset in pockets) {
      canvas.drawCircle(offset, pocketRadius, pocketPaint);
    }

    final margin = size.width * 0.1;
    final slotLength = size.width * 0.65;
    final slotWidth = size.width * 0.04;
    final gap = size.width * 0.10;
    final coinRadius = slotWidth * 0.3;
    final cornerRadius = Radius.circular(size.width * 0.022);

    final slotPaint =
        Paint()
          ..color = Colors.brown
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5;

    final coinPaint = Paint()..color = AppColors.brown!;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(margin + gap, margin, slotLength - 25, slotWidth),
        cornerRadius,
      ),
      slotPaint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(margin, margin + gap, slotWidth, slotLength - 30),
        cornerRadius,
      ),
      slotPaint,
    );

    canvas.drawCircle(
      Offset(margin + gap + 15, margin + slotWidth / 2),
      coinRadius,
      coinPaint,
    );
    canvas.drawCircle(
      Offset(margin + gap + slotLength - 40, margin + slotWidth / 2),
      coinRadius,
      coinPaint,
    );
    canvas.drawCircle(
      Offset(margin + slotWidth / 2, margin + gap + 15),
      coinRadius,
      coinPaint,
    );
    canvas.drawCircle(
      Offset(margin + slotWidth / 2, margin + gap + slotLength - 45),
      coinRadius,
      coinPaint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width - 5 - margin - gap - slotLength + 25,
          size.height - margin - slotWidth,
          slotLength - 10,
          slotWidth,
        ),
        cornerRadius,
      ),
      slotPaint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width - margin - slotWidth,
          size.height - margin - gap - slotLength + 25,
          slotWidth,
          slotLength - 25,
        ),
        cornerRadius,
      ),
      slotPaint,
    );

    canvas.drawCircle(
      Offset(
        size.width - margin - gap - 5,
        size.height - margin - slotWidth + 8,
      ),
      coinRadius,
      coinPaint,
    );
    canvas.drawCircle(
      Offset(
        size.width - margin - gap - slotLength + 34,
        size.height - margin - slotWidth + 8,
      ),
      coinRadius,
      coinPaint,
    );
    canvas.drawCircle(
      Offset(
        size.width - margin - slotWidth + 8,
        size.height - margin - gap - 15,
      ),
      coinRadius,
      coinPaint,
    );
    canvas.drawCircle(
      Offset(
        size.width - margin - slotWidth + 8,
        size.height - margin - gap - slotLength + 40,
      ),
      coinRadius,
      coinPaint,
    );

    final center = Offset(size.width / 2, size.height / 2);
    final pocketDistance = 30.0; // 20-pixel distance

    final pocketCenters = [
      Offset(
        pocketRadius + pocketDistance,
        pocketRadius + pocketDistance,
      ), // top-left pocket
      Offset(
        size.width - pocketRadius - pocketDistance,
        pocketRadius + pocketDistance,
      ), // top-right pocket
      Offset(
        pocketRadius + pocketDistance,
        size.height - pocketRadius - pocketDistance,
      ), // bottom-left pocket
      Offset(
        size.width - pocketRadius - pocketDistance,
        size.height - pocketRadius - pocketDistance,
      ), // bottom-right pocket
    ];

    final linePaint =
        Paint()
          ..color = AppColors.background
          ..strokeWidth = 1.5;

    for (final p in pocketCenters) {
      final direction = (center - p).direction;
      final totalLength = (center - p).distance;
      final lineLength = totalLength - 150;
      final endPoint = p + Offset.fromDirection(direction, lineLength);
      canvas.drawLine(p, endPoint, linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

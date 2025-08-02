//
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'dart:math';
// import '../../../../../core/theme/app_background_color.dart';
// import '../../../../../core/theme/app_colors.dart';
// import '../../../../../core/theme/background_effect.dart';
//
//
//
// class WithdrawalSuccessfulScreen extends StatefulWidget {
//   const  WithdrawalSuccessfulScreen({super.key});
//
//   @override
//   State< WithdrawalSuccessfulScreen> createState() =>
//       _WithdrawalSuccessfulScreenState();
// }
//
// class _WithdrawalSuccessfulScreenState extends State< WithdrawalSuccessfulScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _progress;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(seconds: 4),
//       vsync: this,
//     )..forward();
//
//     _progress = TweenSequence<double>([
//       TweenSequenceItem(
//         tween: Tween<double>(begin: 0.0, end: 0.25),
//         weight: 1,
//       ),
//       TweenSequenceItem(
//         tween: Tween<double>(begin: 0.25, end: 0.5),
//         weight: 1,
//       ),
//       TweenSequenceItem(
//         tween: Tween<double>(begin: 0.5, end: 0.75),
//         weight: 1,
//       ),
//       TweenSequenceItem(
//         tween: Tween<double>(begin: 0.75, end: 1.0),
//         weight: 1,
//       ),
//     ]).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   Widget _buildAnimatedDoubleCircle() {
//     return SizedBox(
//       width: 140,
//       height: 140,
//       child: AnimatedBuilder(
//         animation: _progress,
//         builder: (context, child) {
//           return CustomPaint(
//             painter: DoubleCirclePainter(_progress.value),
//             child: const Center(
//               child: Icon(Icons.check, color: AppColors.green, size: 80),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   @override
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           BackgroundColor(),
//           BackgroundEffect(),
//           Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                    "withdraw_success".tr(),
//                   // "WITHDRAWAL SUCCESSFUL",
//                   style: TextStyle(
//                     fontFamily: 'Mulish',
//                     color: AppColors.whiteColor,
//                     fontSize: 24,
//                     letterSpacing: 2.16,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 40),
//                 _buildAnimatedDoubleCircle(),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// }
//
// class DoubleCirclePainter extends CustomPainter {
//   final double progress;
//
//   DoubleCirclePainter(this.progress);
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint paint = Paint()
//       ..color = AppColors.green
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5;
//
//     final double outerRadius = min(size.width, size.height) / 2 - 5;
//     final double innerRadius = outerRadius - 10;
//     final Offset center = Offset(size.width / 2, size.height / 2);
//
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: outerRadius),
//       -pi / 2,
//       2 * pi * progress,
//       false,
//       paint,
//     );
//
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: innerRadius),
//       -pi / 2,
//       2 * pi * progress,
//       false,
//       paint,
//     );
//   }
//
//   @override
//   bool shouldRepaint(covariant DoubleCirclePainter oldDelegate) {
//     return oldDelegate.progress != progress;
//   }
// }
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import '../../../../../core/theme/app_background_color.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/background_effect.dart';

class WithdrawalSuccessfulScreen extends StatefulWidget {
  const WithdrawalSuccessfulScreen({super.key});

  @override
  State<WithdrawalSuccessfulScreen> createState() =>
      _WithdrawalSuccessfulScreenState();
}

class _WithdrawalSuccessfulScreenState extends State<WithdrawalSuccessfulScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progress;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..forward();

    _progress = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 0.25), weight: 1),
      TweenSequenceItem(tween: Tween<double>(begin: 0.25, end: 0.5), weight: 1),
      TweenSequenceItem(tween: Tween<double>(begin: 0.5, end: 0.75), weight: 1),
      TweenSequenceItem(tween: Tween<double>(begin: 0.75, end: 1.0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAnimatedSingleCircle() {
    return SizedBox(
      width: 140,
      height: 140,
      child: AnimatedBuilder(
        animation: _progress,
        builder: (context, child) {
          return CustomPaint(
            painter: SingleCirclePainter(_progress.value),
            child: Center(
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: AppColors.green.withOpacity(0.1), // light green background
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: AppColors.green, size: 60),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          BackgroundEffect(),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "withdraw_success".tr(),
                  style: const TextStyle(
                    fontFamily: 'Mulish',
                    color: AppColors.whiteColor,
                    fontSize: 24,
                    letterSpacing: 2.16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 40),
                _buildAnimatedSingleCircle(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SingleCirclePainter extends CustomPainter {
  final double progress;

  SingleCirclePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = AppColors.green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0  // thicker stroke
      ..strokeCap = StrokeCap.round; // rounded line ends

    final double radius = min(size.width, size.height) / 2 - 10;
    final Offset center = Offset(size.width / 2, size.height / 2);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2, // start angle at top
      2 * pi * progress, // sweep angle by progress
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant SingleCirclePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

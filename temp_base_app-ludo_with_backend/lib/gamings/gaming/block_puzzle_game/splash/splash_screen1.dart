// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../../../core/theme/app_colors.dart';
// import '../game/block_puzzle_tetris_screen.dart';
//
//
//
// class SplashScreen1 extends StatefulWidget {
//   const SplashScreen1({super.key});
//
//   @override
//   State<SplashScreen1> createState() => _SplashScreen1State();
// }
//
// class _SplashScreen1State extends State<SplashScreen1>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;
//
//   static const double fontSize = 82.0;
//   static const double letterGap = 15.0; // हर letter के बीच बराबर gap
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = AnimationController(
//       duration: const Duration(seconds: 3),
//       vsync: this,
//     );
//
//     _animation = Tween<double>(
//       begin: -150,
//       end: 40.0, // Animated R कितना नीचे आएगा
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.decelerate));
//
//     _controller.addStatusListener((status) {
//       if (status == AnimationStatus.completed) {
//         Future.delayed(const Duration(milliseconds: 500), () {
//           Navigator.pushReplacement(
//             context,
//             PageRouteBuilder(
//               transitionDuration: const Duration(milliseconds: 300),
//               pageBuilder:
//                   (_, __, ___) => BlockPuzzleGameScreen(
//                     matchOptionId: "686cbdbdfe5d3cce810c47c5",
//                     userUniqueId: "1751980121540",
//                     useBonus: true,
//                   ),
//               transitionsBuilder: (_, animation, __, child) {
//                 return FadeTransition(opacity: animation, child: child);
//               },
//             ),
//           );
//         });
//       }
//     });
//
//     _controller.forward();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   Widget buildLetter(
//     String char,
//     Color color,
//     double offsetY, {
//     bool isAnimatedR = false,
//   }) {
//     return Transform.translate(
//       offset: Offset(0, offsetY),
//       child: Stack(
//         children: [
//           // Stroke (Border)
//           Text(
//             char,
//             style: GoogleFonts.slackey(
//               fontSize: fontSize,
//               foreground:
//                   Paint()
//                     ..style = PaintingStyle.stroke
//                     ..strokeWidth = isAnimatedR ? 5 : 3
//                     ..color = AppColors.whiteColor,
//             ),
//           ),
//           // Fill
//           Text(
//             char,
//             style: GoogleFonts.slackey(
//               fontSize: fontSize,
//               color: color,
//               fontWeight: FontWeight.w400,
//               letterSpacing: 1.64,
//               // shadows: [
//               //   Shadow(
//               //     offset: const Offset(2, 5),
//               //     blurRadius: 5,
//               //     color: AppColors.whiteColor.withOpacity(0.2),
//               //   ),
//               // ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           Image.asset('assets/Images/blockpuzzletetris.png', fit: BoxFit.cover),
//           Center(
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 buildLetter('T', AppColors.tetrisred, 0),
//                 SizedBox(width: letterGap),
//                 buildLetter('E', AppColors.tetrisyellow2, 20),
//                 SizedBox(width: letterGap),
//                 buildLetter('T', AppColors.tetrisblue, 40),
//                 SizedBox(width: letterGap),
//                 // Animated R
//                 Stack(
//                   alignment: Alignment.bottomCenter,
//                   children: [
//                     Transform.translate(
//                       offset: const Offset(0, 70),
//                       child: buildLetter('R', Colors.transparent, 0),
//                     ),
//                     AnimatedBuilder(
//                       animation: _animation,
//                       builder: (context, child) {
//                         return Transform.translate(
//                           offset: Offset(0, 30 + _animation.value),
//                           child: child,
//                         );
//                       },
//                       child: buildLetter(
//                         'R',
//                         AppColors.tetrisyellow2,
//                         0,
//                         isAnimatedR: true,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 SizedBox(width: letterGap),
//                 buildLetter('I', AppColors.tetrisgreen, 100),
//                 SizedBox(width: letterGap),
//                 buildLetter('S', AppColors.tetrisred, 120),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

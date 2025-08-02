//
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:playniya_app/gamings/gaming/block_puzzle_game/splash/splash_screen3.dart';
//
// void main() {
//   runApp(
//     const MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen2()),
//   );
// }
// class SplashScreen2 extends StatefulWidget {
//   const SplashScreen2({super.key});
//
//   @override
//   State<SplashScreen2> createState() => _SplashScreen2State();
// }
//
// class _SplashScreen2State extends State<SplashScreen2>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fontSizeAnimation;
//   late Animation<double> _scaleXAnimation;
//   late Animation<double> _spacingMultiplierAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _controller = AnimationController(
//       duration: const Duration(seconds: 1),
//       vsync: this,
//     );
//
//     _controller.addStatusListener((status) {
//       if (status == AnimationStatus.completed) {
//         Future.delayed(const Duration(seconds: 3), () {
//           Navigator.pushReplacement(
//             context,
//             PageRouteBuilder(
//               transitionDuration: const Duration(milliseconds: 100),
//               pageBuilder: (_, __, ___) => const SplashScreen3(),
//               transitionsBuilder: (_, animation, __, child) {
//                 return FadeTransition(
//                   opacity: animation,
//                   child: child,
//                 );
//               },
//             ),
//           );
//         });
//       }
//     });
//
//     _fontSizeAnimation = Tween<double>(begin: 60, end: 50).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//
//     _scaleXAnimation = Tween<double>(begin: 1.0, end: 0.8).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//
//     _spacingMultiplierAnimation = Tween<double>(begin: 1.0, end: 1.0).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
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
//   /// Builds a responsive letter
//   Widget buildLetter({
//     required String char,
//     required double topFactor,  // % of screen height (0.0 to 1.0)
//     required double leftFactor, // % of screen width (0.0 to 1.0)
//     required Color color,
//     required double fontSize,
//     required double scaleX,
//     required double spacingMultiplier,
//     required Size screenSize,
//   }) {
//     double screenWidth = screenSize.width;
//     double screenHeight = screenSize.height;
//     double top = screenHeight * topFactor;
//     double left = screenWidth * leftFactor * spacingMultiplier;
//
//     return Positioned(
//       top: top,
//       left: left,
//       child: Transform.scale(
//         scaleX: scaleX,
//         scaleY: 1.0,
//         child: Text(
//           char,
//           style: GoogleFonts.slackey(
//             fontSize: fontSize * (screenWidth / 400), // scale fontSize
//             color: color,
//             fontWeight: FontWeight.w400,
//             letterSpacing: 1.64,
//             shadows: [
//               Shadow(
//                 offset: const Offset(6, 7),
//                 blurRadius: 35,
//                 color: Colors.white.withOpacity(0.4),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final Size screenSize = MediaQuery.of(context).size;
//     final double screenWidth = screenSize.width;
//
//     // Calculate center-based positioning with consistent gaps
//     final double baseFontSize = _fontSizeAnimation.value * (screenWidth / 400);
//     final double letterWidth = baseFontSize * 0.6; // Approximate letter width
//     final double gapBetweenLetters = screenWidth * 0.025; // Small consistent gap
//     final int totalLetters = 6; // T-E-T-R-I-S
//     final double totalTextWidth = (letterWidth * totalLetters) + (gapBetweenLetters * (totalLetters - 1));
//     final double startX = (screenWidth - totalTextWidth) / 2;
//
//     return Scaffold(
//       body: AnimatedBuilder(
//         animation: _controller,
//         builder: (context, child) {
//           return Stack(
//             fit: StackFit.expand,
//             children: [
//               Image.asset('assets/Images/blockpuzzletetris.png', fit: BoxFit.cover),
//
//               // T E T R I S letters with centered positioning
//               buildLetter(
//                 char: 'T',
//                 topFactor: 0.30,
//                 leftFactor: (startX + (letterWidth + gapBetweenLetters) * 0) / screenWidth,
//                 color: const Color(0xFFFF0000),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//               ),
//               buildLetter(
//                 char: 'E',
//                 topFactor: 0.34,
//                 leftFactor: (startX + (letterWidth + gapBetweenLetters) * 1) / screenWidth,
//                 color: const Color(0xFFE5D911),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//               ),
//               buildLetter(
//                 char: 'T',
//                 topFactor: 0.38,
//                 leftFactor: (startX + (letterWidth + gapBetweenLetters) * 2) / screenWidth,
//                 color: const Color(0xFF0C4EFF),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//               ),
//               buildLetter(
//                 char: 'R',
//                 topFactor: 0.42,
//                 leftFactor: (startX + (letterWidth + gapBetweenLetters) * 3) / screenWidth,
//                 color: const Color(0xFFFFEB3B),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//               ),
//               buildLetter(
//                 char: 'I',
//                 topFactor: 0.46,
//                 leftFactor: (startX + (letterWidth + gapBetweenLetters) * 4) / screenWidth,
//                 color: const Color(0xFF09FD0B),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//               ),
//               buildLetter(
//                 char: 'S',
//                 topFactor: 0.50,
//                 leftFactor: (startX + (letterWidth + gapBetweenLetters) * 5) / screenWidth,
//                 color: const Color(0xFFFF0000),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
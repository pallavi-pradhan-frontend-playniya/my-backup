//
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import 'matchmaking_screen.dart';
//
// void main() {
//   runApp(
//     const MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen3()),
//   );
// }
//
// class SplashScreen3 extends StatefulWidget {
//   const SplashScreen3({super.key});
//
//   @override
//   State<SplashScreen3> createState() => _SplashScreen3State();
// }
//
// class _SplashScreen3State extends State<SplashScreen3>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fontSizeAnimation;
//   late Animation<double> _scaleXAnimation;
//   late Animation<double> _spacingMultiplierAnimation;
//   late Animation<double> _topOffsetFactorAnimation;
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
//     _fontSizeAnimation = Tween<double>(begin: 100, end: 60).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//
//     _scaleXAnimation = Tween<double>(begin: 1.0, end: 0.7).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//
//     _spacingMultiplierAnimation = Tween<double>(begin: 1.0, end: 1.0).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//
//     _topOffsetFactorAnimation = Tween<double>(begin: 0.40, end: 0.10).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//
//     _controller.addStatusListener((status) {
//       if (status == AnimationStatus.completed) {
//         Future.delayed(const Duration(milliseconds: 3), () {
//           Navigator.pushReplacement(
//             context,
//             PageRouteBuilder(
//               transitionDuration: const Duration(milliseconds: 100),
//               pageBuilder: (_, __, ___) => const TetrisblockPuzzlematchmakingScreen(),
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
//     _controller.forward();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   Widget buildLetter({
//     required String char,
//     required double topFactorOffset,
//     required double leftFactor,
//     required Color color,
//     required double fontSize,
//     required double scaleX,
//     required double spacingMultiplier,
//     required Size screenSize,
//     required double baseLeft, // <-- NEW
//   }) {
//     double screenHeight = screenSize.height;
//     double screenWidth = screenSize.width;
//
//     double top = screenHeight * topFactorOffset;
//     double left = baseLeft + screenWidth * leftFactor * spacingMultiplier; // <-- UPDATED
//
//     return Positioned(
//       top: top,
//       left: left,
//       child: Transform.scale(
//         scaleX: scaleX,
//         scaleY: 1.5,
//         child: Text(
//           char,
//           style: GoogleFonts.slackey(
//             fontSize: fontSize * (screenWidth / 400), // scale font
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
//     // These are your leftFactors for each letter
//     final List<double> leftFactors = [0.08, 0.23, 0.38, 0.52, 0.68, 0.78];
//
//     // Estimate letter width (approximate, as font size and scale change)
//     final double fontSize = _fontSizeAnimation.value * (screenWidth / 400);
//     final double scaleX = _scaleXAnimation.value;
//     final double letterWidth = fontSize * scaleX * 0.75; // 0.75 is an estimate
//
//     // Calculate total width of all letters (distance between first and last + letter width)
//     double totalLettersWidth = (leftFactors.last - leftFactors.first) * screenWidth +
//         letterWidth;
//
//     // Calculate baseLeft to center the group
//     double baseLeft = (screenWidth - totalLettersWidth) / 2 - leftFactors.first * screenWidth;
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
//               buildLetter(
//                 char: 'T',
//                 topFactorOffset: _topOffsetFactorAnimation.value,
//                 leftFactor: leftFactors[0],
//                 color: const Color(0xFFFF0000),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//                 baseLeft: baseLeft,
//               ),
//               buildLetter(
//                 char: 'E',
//                 topFactorOffset: _topOffsetFactorAnimation.value + 0.04,
//                 leftFactor: leftFactors[1],
//                 color: const Color(0xFFE5D911),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//                 baseLeft: baseLeft,
//               ),
//               buildLetter(
//                 char: 'T',
//                 topFactorOffset: _topOffsetFactorAnimation.value + 0.08,
//                 leftFactor: leftFactors[2],
//                 color: const Color(0xFF0C4EFF),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//                 baseLeft: baseLeft,
//               ),
//               buildLetter(
//                 char: 'R',
//                 topFactorOffset: _topOffsetFactorAnimation.value + 0.12,
//                 leftFactor: leftFactors[3],
//                 color: const Color(0xFFFFEB3B),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//                 baseLeft: baseLeft,
//               ),
//               buildLetter(
//                 char: 'I',
//                 topFactorOffset: _topOffsetFactorAnimation.value + 0.16,
//                 leftFactor: leftFactors[4],
//                 color: const Color(0xFF09FD0B),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//                 baseLeft: baseLeft,
//               ),
//               buildLetter(
//                 char: 'S',
//                 topFactorOffset: _topOffsetFactorAnimation.value + 0.20,
//                 leftFactor: leftFactors[5],
//                 color: const Color(0xFFFF0000),
//                 fontSize: _fontSizeAnimation.value,
//                 scaleX: _scaleXAnimation.value,
//                 spacingMultiplier: _spacingMultiplierAnimation.value,
//                 screenSize: screenSize,
//                 baseLeft: baseLeft,
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

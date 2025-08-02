// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:playniya_app/gamings/gaming/block_puzzle_game/splash/splash_screen1.dart';
//
// import 'dart:async';
//
// import '../../../../core/theme/app_colors.dart';
//
//
//
//
//
// class CountdownScreen extends StatefulWidget {
//   @override
//   _CountdownScreenState createState() => _CountdownScreenState();
// }
//
// class _CountdownScreenState extends State<CountdownScreen> {
//   int _counter = 3;
//   late Timer _timer;
//
//   final Map<int, Color> numberColors = {
//     3: AppColors.tetrisred,
//     2:AppColors.tetrisyellow2,
//     2:AppColors.tetrisyellow2,
//     1: AppColors.tetrisgreen,
//   };
//
//   @override
//   void initState() {
//     super.initState();
//     startCountdown();
//   }
//
//   void startCountdown() {
//     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       if (_counter > 1) {
//         setState(() {
//           _counter--;
//         });
//       } else {
//         _timer.cancel();
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) =>SplashScreen1()),
//         );
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Center(
//         child: AnimatedSwitcher(
//           duration: Duration(seconds: 1),
//           transitionBuilder: (Widget child, Animation<double> animation) {
//             return ScaleTransition(scale: animation, child: child);
//           },
//           child: Stack(
//         key: ValueKey<int>(_counter),
//         alignment: Alignment.center,
//         children: [
//           // White Border Text
//           Text(
//             '$_counter',
//             style: GoogleFonts.slackey(
//               fontSize: 80,
//               letterSpacing: -4.80,
//               fontWeight: FontWeight.w400,
//               foreground: Paint()
//                 ..style = PaintingStyle.stroke
//                 ..strokeWidth = 4
//                 ..color = Colors.white, // White border
//             ),
//           ),
//
//           // Filled Colored Text
//           Text(
//             '$_counter',
//             style: GoogleFonts.slackey(
//               fontSize: 80,
//               letterSpacing: -4.80,
//               fontWeight: FontWeight.w400,
//               color: numberColors[_counter] ?? Colors.white, // Main color
//             ),
//           ),
//         ],
//       ),
//
//
//
//
//     ),
//       ),
//     );
//   }
// }
//

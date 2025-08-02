// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../../../../../../core/theme/app_colors.dart';
// import '../tik_tak _toe/presentation/result_screen/car_result/card.dart';
// import '../tik_tak _toe/presentation/result_screen/green_button.dart';
// import '../tik_tak _toe/presentation/result_screen/winner/common_button.dart';
// import '../tik_tak _toe/presentation/result_screen/winner/common_widgets.dart';
//
//
//
// void main() {
//   runApp(MaterialApp(home: FourthScreen()));
// }
//
// class FourthScreen extends StatelessWidget {
//   const FourthScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//         title: IconButton(
//           onPressed: () {},
//           icon: Icon(Icons.arrow_back_ios, color: AppColors.whiteColor, size: 24),
//         ),
//         actions: [
//           Container(
//             padding: EdgeInsets.symmetric(
//               horizontal: screenWidth * 0.03,
//               vertical: screenHeight * 0.008,
//             ),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(15),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.3),
//                 width: 1,
//               ),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Icon(
//                   Icons.account_balance_wallet,
//                   color: AppColors.whiteColor,
//                   size: 16,
//                 ),
//                 const SizedBox(width: 4),
//                 Text(
//                   '₹80.10',
//                   style: GoogleFonts.inter(
//                     color:  AppColors.whiteColor,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Color(0xFF4A6B7C),
//               Color(0xFF2D4A5A),
//               Color(0xFF1E3A47),
//               Color(0xFF0F2B35),
//               Color(0xFF1B4332),
//               Color(0xFF2D5A3D),
//             ],
//             stops: [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
//           ),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(18.0),
//           child: SingleChildScrollView(
//             child: Column(
//               // mainAxisSize: MainAxisSize.min,
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: 20),
//                 // Top App Bar
//                 Stack(
//                   clipBehavior: Clip.none,
//                   children: [
//                     ResultTextTitle(text: '4', isWin: false, fontSize: 190),
//                     Positioned(
//                       top: -20,
//                       right: -20,
//                       child: ResultTextTitle(
//                         text: 'th',
//                         isWin: false,
//                         fontSize: 50,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     children: [
//                       AnimatedLeaderboardCard(
//                         rank: 1,
//                         playerName: 'Player45620',
//                         score: '2,807',
//                         winAmount: '210.00',
//                         imagePath: 'assets/match_macking/j.png',
//                         isWinner: true,
//                         isMainPlayer: true,
//                         animationDelay: 200,
//                       ),
//                       CustomLeaderboardCard(
//                         rank: 2,
//                         playerName: 'Player45620',
//                         score: '2,675',
//                         isMainPlayer: true,
//                         profileImage: 'assets/match_macking/j.png',
//                         animationDelay: 1400, // 2 seconds after card 1
//                       ),
//                       CustomLeaderboardCard(
//                         rank: 3,
//                         playerName: 'Player45620',
//                         score: '2,615',
//                         isMainPlayer: true,
//                         profileImage: 'assets/match_macking/j.png',
//                         animationDelay: 1600, // 3 seconds after card 2
//                       ),
//                     ],
//                   ),
//                 ),
//                 CustomLeaderboardCard(
//                   rank: 4,
//                   playerName: 'You',
//                   score: '2,600',
//                   isMainPlayer: true,
//                   isHighlighted: true,
//                   profileImage: 'assets/match_macking/j.png',
//                   animationDelay: 800,
//                 ),
//
//                 SizedBox(height: 20),
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
//                   child: Column(
//                     children: [
//                       GradientButton(
//                         text: 'Play with ₹500 to win ₹1000',
//                         icon: Icons.emoji_events,
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFFFFAC01), Color(0xFFFFD44F)],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ),
//                         onPressed: () {},
//                       ),
//
//                       SizedBox(height: 10),
//
//                       CommonGreenButton(
//                         text: 'PLAY NEW GAME',
//                         onTap: () {
//
//                         },
//                         backgroundColor: AppColors.buttonColor,
//                         textColor: AppColors.whiteColor,
//                       ),
//
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

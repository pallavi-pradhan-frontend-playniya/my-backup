// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../../core/theme/app_colors.dart';
// import '../tik_tak _toe/presentation/result_screen/green_button.dart';
// import '../tik_tak _toe/presentation/result_screen/winner/common_button.dart';
// import '../tik_tak _toe/presentation/result_screen/winner/common_widgets.dart';
// import '../tik_tak _toe/presentation/result_screen/car_result/card.dart';
//
// void main() {
//   runApp(MaterialApp(home: ThirdScreen()));
// }
//
// class ThirdScreen extends StatelessWidget {
//   const ThirdScreen({super.key});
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
//           icon: Icon(Icons.arrow_back_ios, color: Colors.white, size: 24),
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
//                   color: Colors.white,
//                   size: 16,
//                 ),
//                 const SizedBox(width: 4),
//                 Text(
//                   '₹80.10',
//                   style: GoogleFonts.inter(
//                     color: Colors.white,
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
//           child: Column(
//             // mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               SizedBox(height: 20),
//               // Top App Bar
//               Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   ResultTextTitle(text: '3', isWin: false, fontSize: 190),
//                   Positioned(
//                     top: -20, // adjust to place near top-right
//                     right: -25, // adjust for horizontal alignment
//                     child: ResultTextTitle(
//                       text: 'rd',
//                       isWin: false,
//                       fontSize: 50,
//                     ),
//                   ),
//                 ],
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   children: [
//                     AnimatedLeaderboardCard(
//                       rank: 1,
//                       playerName: 'Player45620',
//                       score: '2,807',
//                       winAmount: '210.00',
//                       imagePath: 'assets/Images/pro1.png',
//                       isWinner: true,
//                       isMainPlayer: true,
//                       animationDelay: 200,
//                     ),
//                     CustomLeaderboardCard(
//                       rank: 2,
//                       playerName: 'You',
//                       score: '2,675',
//                       isMainPlayer: true,
//                       profileImage: 'assets/Images/pro1.png',
//                       animationDelay: 1400, // 2 seconds after card 1
//                     ),
//                   ],
//                 ),
//               ),
//               CustomLeaderboardCard(
//                 rank: 3,
//                 isHighlighted: true,
//                 playerName: 'Player45620',
//                 score: '2,615',
//                 isMainPlayer: true,
//                 profileImage: 'assets/Images/pro1.png',
//                 animationDelay: 1600, // 3 seconds after card 2
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: CustomLeaderboardCard(
//                   rank: 4,
//                   playerName: 'Player45620',
//                   score: '2,600',
//                   isMainPlayer: true,
//                   profileImage: 'assets/Images/pro1.png',
//                   animationDelay: 800, // 2 seconds after card 3
//                 ),
//               ),
//
//               SizedBox(height: 20),
//               GradientButton(
//                 text: 'Play with ₹500 to win ₹1000',
//                 icon: Icons.emoji_events,
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFFFFAC01), Color(0xFFFFD44F)],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 onPressed: () {},
//               ),
//
//               SizedBox(height: 20),
//
//               CommonGreenButton(
//                 text: 'PLAY NEW GAME',
//                 onTap: () {
//                   print('Play New Game tapped!');
//                 },
//                 backgroundColor: AppColors.buttonColor,
//                 textColor: AppColors.whiteColor,
//               ),
//
//               // Buttons
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

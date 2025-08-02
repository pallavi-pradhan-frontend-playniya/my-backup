// import 'package:dotted_border/dotted_border.dart';
// import 'package:flutter/material.dart';
// import 'dart:async';
// import 'package:playniya/core/theme/app_colors.dart';
// import 'package:playniya/features/gaming/block_puzzle_game/tutorial/first/widget.dart';
// import 'package:playniya/features/gaming/presentation/widgets/common_button.dart';
//
// import '../../../../../core/theme/app_colors.dart';
// import '../second/second_screen.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Game Tutorial UI',
//       theme: ThemeData(brightness: Brightness.dark, fontFamily: 'Arial'),
//       home: const TutorialFirstScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
//
// class TutorialFirstScreen extends StatefulWidget {
//   const TutorialFirstScreen({super.key});
//
//   @override
//   State<TutorialFirstScreen> createState() => _TutorialFirstScreenState();
// }
//
// class _TutorialFirstScreenState extends State<TutorialFirstScreen>
//     with SingleTickerProviderStateMixin {
//   late Timer _timer;
//   bool _showPastedBlock = false;
//   bool _isAnimationActive = true;
//
//   late AnimationController _animationController;
//   final GlobalKey _startKey = GlobalKey();
//   final GlobalKey _endKey = GlobalKey();
//   bool _isAnimationReady = false;
//
//   static const int gridDim = 10;
//
//   @override
//   void initState() {
//     super.initState();
//
//     _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
//       if (mounted && _isAnimationActive) {
//         setState(() {
//           _showPastedBlock = !_showPastedBlock;
//           if (!_showPastedBlock && _isAnimationReady) {
//             _animationController.forward(from: 0.0);
//           }
//         });
//       }
//     });
//
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     );
//
//     _animationController.addStatusListener((status) {
//       if (status == AnimationStatus.completed && _isAnimationActive) {
//         if (mounted) {
//           setState(() {
//             _showPastedBlock = true;
//           });
//         }
//       }
//     });
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (_startKey.currentContext != null && _endKey.currentContext != null) {
//         setState(() {
//           _isAnimationReady = true;
//           if (_isAnimationActive) {
//             _animationController.forward(from: 0.0);
//           }
//         });
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer.cancel();
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final double gridWidth = MediaQuery.of(context).size.width * 0.65;
//     final double cellSize = gridWidth / gridDim;
//
//     return Scaffold(
//       body: Stack(
//         children: [
//           TutorialWidgets2.buildBackgroundImage(),
//           _buildTutorialModal(context, cellSize, gridWidth),
//
//           if (_isAnimationReady && !_showPastedBlock && _isAnimationActive)
//             AnimatedBuilder(
//               animation: _animationController,
//               builder: (context, child) {
//                 final RenderBox? startBox =
//                     _startKey.currentContext?.findRenderObject() as RenderBox?;
//                 final RenderBox? endBox =
//                     _endKey.currentContext?.findRenderObject() as RenderBox?;
//
//                 if (startBox == null || endBox == null)
//                   return const SizedBox.shrink();
//
//                 final Offset startOffset = startBox.localToGlobal(Offset.zero);
//                 final Offset endOffset = endBox.localToGlobal(Offset.zero);
//
//                 final currentOffset = Tween<Offset>(
//                   begin: startOffset,
//                   end: endOffset,
//                 ).transform(_animationController.value);
//
//                 if (_animationController.status != AnimationStatus.completed) {
//                   return Positioned(
//                     top: currentOffset.dy,
//                     left: currentOffset.dx,
//                     child: child!,
//                   );
//                 }
//                 return const SizedBox.shrink();
//               },
//               child: Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   TutorialWidgets2.buildTetrisPiece(
//                     const [
//                       [1, 0],
//                       [1, 0],
//                       [1, 1],
//                     ],
//                     AppColors.tetrisyellow,
//                     cellSize,
//                   ),
//                   Positioned(
//                     bottom: -10,
//                     right: -10,
//                     child: Icon(
//                       Icons.touch_app,
//                       color: Colors.white.withOpacity(0.8),
//                       size: 30,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTutorialModal(
//     BuildContext context,
//     double cellSize,
//     double gridWidth,
//   ) {
//     return Center(
//       child: Stack(
//         clipBehavior: Clip.none,
//         alignment: Alignment.center,
//         children: [
//           Container(
//             width: MediaQuery.of(context).size.width * 0.85,
//             height: MediaQuery.of(context).size.height / 1.39,
//             decoration: BoxDecoration(
//               color: const Color(0xFF485864),
//               borderRadius: BorderRadius.circular(25),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.8),
//                 width: 1.5,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.3),
//                   blurRadius: 15,
//                   spreadRadius: 5,
//                 ),
//               ],
//             ),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: const [
//                       SizedBox(height: 20),
//
//                       Text(
//                         '1. Drag & Drop',
//                         //"drag".tr(),
//                         style: TextStyle(
//                           color: AppColors.whiteColor,
//                           fontSize: 14,
//                           fontWeight: FontWeight.bold,
//                           shadows: [
//                             Shadow(
//                               color: Colors.black54,
//                               blurRadius: 2,
//                               offset: Offset(1, 1),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 5),
//                       Text(
//                         'Hold and drag blocks into empty spaces to clear lines.',
//                         //"Drag_message".tr(),
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 15),
//                   _buildGameBoard(cellSize),
//                   const SizedBox(height: 15),
//                   _buildNextPiecesSection(cellSize),
//                   const SizedBox(height: 10),
//                   TutorialWidgets2.buildPageIndicator(),
//                   const SizedBox(height: 10),
//                   // TutorialWidgets2.buildNextButton(context, () {}),
//                   TutorialWidgets2.buildNextButton(
//                     context,
//                         () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => TutorialScreen()),
//                       );
//                     },
//                   )
//
//
//                   ,const SizedBox(height: 5),
//
//                 ],
//               ),
//             ),
//           ),
//           Positioned(
//             top: 0,
//             right: 0,
//             child: GestureDetector(
//               onTap: () {
//                 setState(() {
//                   _isAnimationActive = false;
//                 });
//                 _timer.cancel();
//                 _animationController.stop();
//                 print("Animation stopped by user.");
//               },
//               child: Container(
//                 padding: const EdgeInsets.all(4),
//                 decoration: BoxDecoration(
//                   color: AppColors.tetrisred,
//                   shape: BoxShape.circle,
//                   border: Border.all(color: AppColors.whiteColor, width: 1),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.3),
//                       blurRadius: 4,
//                       offset: const Offset(2, 2),
//                     ),
//                   ],
//                 ),
//                 child: IconButton(
//                   onPressed: () {},
//                   icon: const Icon(
//                     Icons.close,
//                     color: AppColors.whiteColor,
//                     size: 24,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildGameBoard(double cellSize) {
//     const int startIdx = 37;
//     final List<int> lShapeIndices = [
//       startIdx,
//       startIdx + gridDim,
//       startIdx + gridDim * 2,
//       startIdx + gridDim * 2 + 1,
//     ];
//     final Map<int, Color> filledBlocks = {
//       80: AppColors.tetrisblue,
//       81: AppColors.tetrisblue,
//       90: AppColors.tetrisblue,
//       91: AppColors.tetrisred,
//       92: AppColors.tetrisred,
//       93: AppColors.tetrisgreen,
//       94: AppColors.tetrisblue,
//       95: AppColors.tetrisgreen,
//       96: AppColors.tetrisgreen,
//       97: AppColors.tetrisred,
//       98: AppColors.tetrisgreen,
//       72: AppColors.tetrisgreen,
//       73: AppColors.tetrisgreen,
//       74: AppColors.tetrisyellow,
//       75: AppColors.tetrisyellow,
//       76: AppColors.tetrisred,
//       77: AppColors.tetrisred,
//       64: AppColors.tetrisyellow,
//       65: AppColors.tetrisyellow,
//       83: AppColors.tetrisyellow,
//       84: AppColors.tetrisyellow,
//     };
//     if (_showPastedBlock) {
//       for (var i in lShapeIndices) {
//         filledBlocks[i] = AppColors.tetrisyellow;
//       }
//     }
//     return Container(
//       width: gridDim * cellSize,
//       height: gridDim * cellSize,
//       decoration: BoxDecoration(
//         border: Border.all(color: Color(0xFF94E7EA), width: 4),
//         borderRadius: BorderRadius.circular(10),
//         color: Color(0xFF465762).withOpacity(1),
//         boxShadow: [
//           BoxShadow(
//             color: Color(0xFF94E7EA).withOpacity(0.8),
//             blurRadius: 10,
//             spreadRadius: 4,
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.5),
//             blurRadius: 8,
//             offset: const Offset(3, 3),
//           ),
//         ],
//       ),
//       child: GridView.builder(
//         padding: EdgeInsets.zero,
//         physics: const NeverScrollableScrollPhysics(),
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: gridDim,
//           mainAxisSpacing: 1,
//           crossAxisSpacing: 1,
//         ),
//         itemCount: gridDim * gridDim,
//         itemBuilder: (c, index) {
//           if (filledBlocks.containsKey(index)) {
//             return Container(
//               decoration: BoxDecoration(
//                 color: filledBlocks[index],
//                 borderRadius: BorderRadius.circular(3),
//                 border: Border.all(
//                   color: Colors.white.withOpacity(0.8),
//                   width: 1.5,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.5),
//                     blurRadius: 3,
//                     offset: const Offset(2, 2),
//                   ),
//                 ],
//               ),
//             );
//           }
//           if (!_showPastedBlock && lShapeIndices.contains(index)) {
//             final key = index == startIdx ? _endKey : null;
//             return DottedBorder(
//               color: AppColors.whiteColor,
//               strokeWidth: 1.5,
//               dashPattern: const [3, 3],
//               padding: EdgeInsets.zero,
//               child: Container(key: key),
//             );
//           }
//           return Container(
//             color: Colors.white.withOpacity(0.05),
//             margin: const EdgeInsets.all(0.5),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildNextPiecesSection(double cellSize) {
//     double nextBlockSize = cellSize;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20.0),
//           child: const Text(
//             "Next:",
//             style: TextStyle(
//               color: Colors.white70,
//               fontSize: 14,
//               shadows: [
//                 Shadow(
//                   color: AppColors.background,
//                   blurRadius: 1,
//                   offset: Offset(1, 1),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           width: gridDim * cellSize,
//           height: MediaQuery.of(context).size.height * 0.15,
//
//           decoration: BoxDecoration(
//             color: Color(0xFF465762).withOpacity(1),
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: Color(0xFF94E7EA), width: 2),
//             boxShadow: [
//               BoxShadow(
//                 color: Color(0xFF94E7EA).withOpacity(0.4),
//                 blurRadius: 6,
//                 offset: const Offset(2, 2),
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               TutorialWidgets2.buildTetrisPiece(
//                 const [
//                   [0, 1, 0],
//                   [1, 1, 1],
//                 ],
//                 AppColors.tetrisred,
//                 nextBlockSize,
//               ),
//               TutorialWidgets2.buildTetrisPiece(
//                 const [
//                   [1, 1],
//                   [1, 1],
//                 ],
//                 AppColors.tetrisblue,
//                 nextBlockSize,
//               ),
//               Opacity(
//                 opacity: (_showPastedBlock || !_isAnimationActive) ? 0.0 : 1.0,
//                 child: Container(
//                   key: _startKey,
//                   child: Stack(
//                     clipBehavior: Clip.none,
//                     children: [
//                       TutorialWidgets2.buildTetrisPiece(
//                         const [
//                           [1, 0],
//                           [1, 0],
//                           [1, 1],
//                         ],
//                         AppColors.yellow,
//                         nextBlockSize,
//                       ),
//                       Positioned(
//                         bottom: -10,
//                         right: -10,
//                         child: Icon(
//                           Icons.touch_app,
//                           color: Colors.white.withOpacity(0.8),
//                           size: 30,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

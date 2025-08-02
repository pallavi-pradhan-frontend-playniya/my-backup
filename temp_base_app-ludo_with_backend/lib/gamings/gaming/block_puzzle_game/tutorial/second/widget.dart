import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class TetrisWidgets {
  static Widget buildSmallBlock(Color color, double size) => Container(
    width: size,
    height: size,
    margin: const EdgeInsets.all(0.5),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(size * 0.1),
      border: Border.all(color: Colors.white.withOpacity(.8), width: 1),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.3),
          blurRadius: 2,
          offset: const Offset(1, 1),
        ),
      ],
    ),
  );

  static Widget buildTetrisPiece(
    List<List<int>> shape,
    Color color,
    double blockSize,
  ) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children:
        shape
            .map(
              (r) => Row(
                mainAxisSize: MainAxisSize.min,
                children:
                    r
                        .map(
                          (c) =>
                              c == 1
                                  ? buildSmallBlock(color, blockSize)
                                  : SizedBox(
                                    width: blockSize + 1,
                                    height: blockSize + 1,
                                  ),
                        )
                        .toList(),
              ),
            )
            .toList(),
  );

  static Widget buildDraggablePiece(double blockSize) => Stack(
    clipBehavior: Clip.none,
    children: [
      buildTetrisPiece(
        const [
          [1, 0],
          [1, 0],
          [1, 1],
        ],
        AppColors.yellow,
        blockSize,
      ),
      Positioned(
        bottom: -10,
        right: -10,
        child: Icon(
          Icons.touch_app,
          color: Colors.white.withOpacity(0.8),
          size: 30,
        ),
      ),
    ],
  );

  static Widget buildGameBoard({
    required double cellSize,
    required int gridDim,
    required bool showPastedBlock,
    required bool linesAreFlashing,
    required bool linesAreCleared,
    required GlobalKey endKey,
  }) {
    final List<int> landingPosition = [70, 80, 90, 91];
    final Map<int, Color> filledBlocks = {};

    // Fill bottom rows
    for (int i = 80; i <= 99; i++)
      if (!landingPosition.contains(i)) filledBlocks[i] = AppColors.tetrisblue;
    for (int i = 71; i <= 79; i++)
      if (i != 71) filledBlocks[i] = AppColors.tetrisgreen;

    // Add specific blocks
    filledBlocks.addAll({
      49: AppColors.tetrisblue,
      48: AppColors.tetrisblue,
      58: AppColors.tetrisblue,
      59: AppColors.tetrisblue,
      56: AppColors.tetrisred,
      65: AppColors.tetrisred,
      66: AppColors.tetrisred,
      67: AppColors.tetrisred,
      71: AppColors.tetrisgreen,
      72: AppColors.tetrisgreen,
    });

    if (showPastedBlock)
      for (var i in landingPosition) filledBlocks[i] = AppColors.tetrisyellow;

    final List<int> linesToClear =
        showPastedBlock ? List.generate(20, (i) => i + 80) : [];
    if (linesAreFlashing)
      for (final index in linesToClear)
        filledBlocks[index] = AppColors.tetrisyellow;
    else if (linesAreCleared)
      for (final index in linesToClear) filledBlocks.remove(index);

    return Container(
      width: gridDim * cellSize,
      height: gridDim * cellSize,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF94E7EA), width: 4),
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFF465762),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF94E7EA).withOpacity(0.8),
            blurRadius: 10,
            spreadRadius: 4,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(3, 3),
          ),
        ],
      ),
      child: GridView.builder(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: gridDim,
          mainAxisSpacing: 1,
          crossAxisSpacing: 1,
        ),
        itemCount: gridDim * gridDim,
        itemBuilder: (c, index) {
          if (filledBlocks.containsKey(index)) {
            return Container(
              decoration: BoxDecoration(
                color: filledBlocks[index],
                borderRadius: BorderRadius.circular(3),
                border: Border.all(
                  color: Colors.white.withOpacity(0.8),
                  width: 1.5,
                ),
              ),
            );
          }
          if (!showPastedBlock && landingPosition.contains(index)) {
            return DottedBorder(
              color: AppColors.whiteColor,
              strokeWidth: 1.5,
              dashPattern: const [3, 3],
              padding: EdgeInsets.zero,
              child: Container(
                key: index == landingPosition.first ? endKey : null,
              ),
            );
          }
          return Container(
            color: Colors.white.withOpacity(0.05),
            margin: const EdgeInsets.all(0.5),
          );
        },
      ),
    );
  }

  static Widget buildNextPiecesSection({
    required double cellSize,
    required int gridDim,
    required BuildContext context,
    required bool showPastedBlock,
    required bool isAnimationActive,
    required GlobalKey startKey,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Text(
          //"Next:",
          "next".tr(),
          style: TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ),
      const SizedBox(height: 8),
      Container(
        width: gridDim * cellSize,
        height: MediaQuery.of(context).size.height * 0.15,
        decoration: BoxDecoration(
          color: const Color(0xFF465762),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF94E7EA), width: 2),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF94E7EA).withOpacity(0.4),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            buildTetrisPiece(
              const [
                [0, 1, 0],
                [1, 1, 1],
              ],
              AppColors.tetrisred,
              cellSize,
            ),
            buildTetrisPiece(
              const [
                [1, 1],
                [1, 1],
              ],
              AppColors.tetrisblue,
              cellSize,
            ),
            Opacity(
              opacity: (showPastedBlock || !isAnimationActive) ? 0.0 : 1.0,
              child: Container(
                key: startKey,
                child: buildDraggablePiece(cellSize),
              ),
            ),
          ],
        ),
      ),
    ],
  );

  static Widget buildPageIndicator() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: Colors.grey[600],
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.6), width: 2),
        ),
      ),const SizedBox(width: 18),
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.8), width: 1),
        ),
      ),

    ],
  );
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart';

import '../../../../core/theme/app_colors.dart';

import 'block_puzzle_tetris_screen.dart';
import 'block_shape.dart';

class GameWidgets {
  static Widget buildHeader({
    required int score,
    required int playerScore,
    required int? timeLeft,
    required int countdown,
    required VoidCallback onSoundToggle,
    required VoidCallback onSettings,
  }) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: AppColors.buttonColor,
                        child: const Icon(
                          Icons.person,
                          color: AppColors.eventcard2,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'YOUR SCORE : ',
                        // "your_score".tr(),
                        style: GoogleFonts.slackey(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      _buildStrokedText('$score'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.red,
                        radius: 10,
                        child: const Icon(
                          Icons.person,
                          color: AppColors.eventcard2,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'PLAYERX0123 : ',
                        style: GoogleFonts.slackey(
                          color: AppColors.whiteColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      _buildStrokedText('$playerScore'),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: onSoundToggle,
                    icon: const Icon(Icons.volume_off),
                    color: AppColors.whiteColor,
                  ),
                  IconButton(
                    onPressed: onSettings,
                    icon: const Icon(Icons.settings),
                    color: AppColors.whiteColor,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (timeLeft != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Time Left : ',
                  style: GoogleFonts.slackey(
                    color: AppColors.whiteColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                _buildStrokedText(' $timeLeft'),
              ],
            ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                 "countdown".tr(),
                style: GoogleFonts.roboto(
                  color: AppColors.whiteColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              _buildStrokedText(' $countdown'),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _buildStrokedText(String text) {
    return Stack(
      children: [
        Text(
          text,
          style: GoogleFonts.slackey(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            foreground:
                Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 3
                  ..color = AppColors.whiteColor,
          ),
        ),
        Text(
          text,
          style: GoogleFonts.slackey(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.red,
          ),
        ),
      ],
    );
  }

  static Widget buildBlockWidget(BlockShape block, {bool isDragging = false}) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children:
            block.shape.map((row) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children:
                    row.map((hasBlock) {
                      if (hasBlock == 0) {
                        return Container(
                          width: 18.0,
                          height: 18.0,
                          margin: const EdgeInsets.all(0.5),
                          decoration: const BoxDecoration(
                            color: Colors.transparent,
                          ),
                        );
                      }
                      return Container(
                        width: 18.0,
                        height: 18.0,
                        margin: const EdgeInsets.all(0.1),
                        decoration: BoxDecoration(
                          color: BlockPuzzleGameScreen.getColor(hasBlock),
                          border: Border.all(
                            color: AppColors.whiteColor,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(.5),
                              blurRadius: isDragging ? 2 : 1,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
              );
            }).toList(),
      ),
    );
  }

  static Widget buildGameOverDialog({
    required BuildContext context,
    required int score,
    required VoidCallback onPlayAgain,
  }) {
    return AlertDialog(
      backgroundColor: AppColors.cardcolor1,
      title: const Text(
        'Game Over!',
        style: TextStyle(color: AppColors.whiteColor, fontSize: 24),
      ),
      content: Text(
        'Your Final Score: $score',
        style: const TextStyle(color: AppColors.whiteColor, fontSize: 18),
      ),
      actions: [
        TextButton(
          onPressed: onPlayAgain,
          child: const Text(
            'Play Again',
            style: TextStyle(color: AppColors.tetrisgreen, fontSize: 16),
          ),
        ),
      ],
    );
  }
}

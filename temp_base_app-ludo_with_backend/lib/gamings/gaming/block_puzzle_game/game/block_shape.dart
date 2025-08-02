import 'dart:math';
import 'package:flutter/material.dart';
import 'block_puzzle_tetris_screen.dart';

class BlockShape {
  final List<List<int>> shape;
  final Color color;
  final int? index; // ✅ newly added
  int? dragStartRow;
  int? dragStartCol;

  BlockShape(this.shape, this.color, [this.index]);

  static BlockShape getShape(List<List<int>> shape, {int? index}) {
    int? getValue(List<List<int>> shape) {
      for (var row in shape) {
        for (var value in row) {
          if (value != 0) return value;
        }
      }
      return null;
    }

    int colorNumber = getValue(shape) ?? 0;
    Color colorValue =
        BlockPuzzleGameScreen.getColor(colorNumber) ?? Colors.white;

    return BlockShape(shape, colorValue, index); // ✅ pass index here
  }
}

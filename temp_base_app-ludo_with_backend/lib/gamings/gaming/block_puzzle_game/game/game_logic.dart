// import 'dart:ui';

import 'package:flutter/material.dart';

import 'block_shape.dart';

class GameLogic {
  static bool canPlaceBlock(
    BlockShape block,
    int startRow,
    int startCol,
    List<List<Color?>> grid,
  ) {
    for (int i = 0; i < block.shape.length; i++) {
      for (int j = 0; j < block.shape[i].length; j++) {
        if (block.shape[i][j] != 0) {
          int gridRow = startRow + i;
          int gridCol = startCol + j;
          if (gridRow < 0 ||
              gridRow >= 10 ||
              gridCol < 0 ||
              gridCol >= 10 ||
              grid[gridRow][gridCol] != null) {
            return false;
          }
        }
      }
    }
    return true;
  }

  static void placeBlock(
    BlockShape block,
    int startRow,
    int startCol,
    List<List<Color?>> grid,
  ) {
    for (int i = 0; i < block.shape.length; i++) {
      for (int j = 0; j < block.shape[i].length; j++) {
        if (block.shape[i][j] != 0) {
          int gridRow = startRow + i;
          int gridCol = startCol + j;
          grid[gridRow][gridCol] = block.color;
        }
      }
    }
  }

  static List<List<Color?>> updatePreview(
    BlockShape block,
    int dropRow,
    int dropCol,
    List<List<Color?>> grid,
  ) {
    List<List<Color?>> previewGrid = List.generate(
      10,
      (_) => List.filled(10, null),
    );

    int startRow = dropRow - (block.dragStartRow ?? 0);
    int startCol = dropCol - (block.dragStartCol ?? 0);

    bool canPlace = canPlaceBlock(block, startRow, startCol, grid);
    Color previewColor =
        canPlace ? block.color.withOpacity(0.5) : Colors.red.withOpacity(0.5);

    for (int i = 0; i < block.shape.length; i++) {
      for (int j = 0; j < block.shape[i].length; j++) {
        if (block.shape[i][j] != 0) {
          int gridRow = startRow + i;
          int gridCol = startCol + j;
          if (gridRow >= 0 && gridRow < 10 && gridCol >= 0 && gridCol < 10) {
            previewGrid[gridRow][gridCol] = previewColor;
          }
        }
      }
    }
    return previewGrid;
  }

  static Map<String, List<int>> getCompletedLines(List<List<Color?>> grid) {
    List<int> rowsToClear = [];
    List<int> colsToClear = [];

    for (int row = 0; row < 10; row++) {
      if (grid[row].every((cell) => cell != null)) rowsToClear.add(row);
    }

    for (int col = 0; col < 10; col++) {
      bool isComplete = true;
      for (int row = 0; row < 10; row++) {
        if (grid[row][col] == null) {
          isComplete = false;
          break;
        }
      }
      if (isComplete) colsToClear.add(col);
    }

    return {'rows': rowsToClear, 'cols': colsToClear};
  }

  static void clearLines(
    List<int> rows,
    List<int> cols,
    List<List<Color?>> grid,
  ) {
    for (int row in rows) {
      for (int col = 0; col < 10; col++) {
        grid[row][col] = null;
      }
    }
    for (int col in cols) {
      for (int row = 0; row < 10; row++) {
        grid[row][col] = null;
      }
    }
  }

  // static List<BlockShape> generateNextBlocks(shapes) {
  //   print(shapes.runtimeType);
  //   return [
  //     BlockShape.getShape(shapes[0]),
  //     BlockShape.getShape(shapes[1]),
  //     BlockShape.getShape(shapes[2]),
  //   ];
  // }

  // static List<BlockShape> generateNextBlocks(dynamic shapes) {
  //   print(shapes.runtimeType);

  //   return (shapes as List).map<BlockShape>((shape) {
  //     return BlockShape.getShape(shape);
  //   }).toList();
  // }

  static List<BlockShape> generateNextBlocks(dynamic shapes) {
    print('🔴 inside generate block, shape: $shapes');
    return List.generate(shapes.length, (index) {
      return BlockShape.getShape(shapes[index], index: index);
    });
  }
}

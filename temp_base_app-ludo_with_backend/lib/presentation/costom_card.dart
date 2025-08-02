import 'package:flutter/material.dart';

class CustomHomeTileLayout extends StatelessWidget {
  const CustomHomeTileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Adjust widths based on screen size
    final leftTileWidth = screenWidth * 0.53;
    final rightTileWidth = screenWidth * 0.36;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left vertical tile
            Container(
              height: 370,
              width: leftTileWidth,
              decoration: BoxDecoration(
                color: const Color(0xFF3BA0A3),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(width: 12),

            // Right column with 2 stacked tiles
            Column(
              children: [
                Container(
                  height: 170,
                  width: rightTileWidth,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3BA0A3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  height: 170,
                  width: rightTileWidth,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3BA0A3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

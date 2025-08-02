import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ShimmerCard extends StatelessWidget {
  final AnimationController shimmerController;

  const ShimmerCard({
    Key? key,
    required this.shimmerController,
  }) : super(key: key);

  Widget _buildShimmerElement({required double width, required double height, BorderRadiusGeometry? borderRadius}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(4),
        gradient: LinearGradient(
          begin: Alignment(-1.0 - (shimmerController.value * 2), 0.0), // Adjusted for better movement
          end: Alignment(1.0 + (shimmerController.value * 2), 0.0),   // Adjusted for better movement
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.3),
            Colors.white.withOpacity(0.1),
          ],
          stops: [ // These stops make the shimmer effect more pronounced
            0.4, // Start of the brighter part
            0.5, // Middle of the brighter part
            0.6, // End of the brighter part
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: shimmerController,
      builder: (context, child) {
        return Container(
          margin: EdgeInsets.only(bottom: 12),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF418996), Color(0xFF504486)], // Match card background
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildShimmerElement(width: 90, height: 24, borderRadius: BorderRadius.circular(8)),
                  SizedBox(height: 8),
                  _buildShimmerElement(width: 140, height: 32),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      _buildShimmerElement(width: 70, height: 16),
                      SizedBox(width: 10),
                      _buildShimmerElement(width: 90, height: 16),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildShimmerElement(width: 80, height: 36, borderRadius: BorderRadius.circular(5)),
                  SizedBox(height: 5),
                  _buildShimmerElement(width: 70, height: 12),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
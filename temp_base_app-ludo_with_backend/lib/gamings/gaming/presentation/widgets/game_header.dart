import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class GameHeader extends StatelessWidget {
  final String? gameName;
  final String? gameImage;
  final VoidCallback onBackPress;

  const GameHeader({
    Key? key,
    required this.gameName,
    required this.gameImage,
    required this.onBackPress,
  }) : super(key: key);

  TextStyle get _titleStyle => TextStyle(
    fontSize: 45,
    fontWeight: FontWeight.w700,
    fontFamily: 'Signika',
    letterSpacing: 1.8,
    color: AppColors.whiteColor,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 45,
          child: GestureDetector(
            onTap: onBackPress,
            child: Padding(
              padding: const EdgeInsets.only(top: 28.0),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.whiteColor,
              ),
            ),
          ),
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded( // Added Expanded to prevent overflow if text is too long
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gameName?.split(' ').first.toUpperCase() ?? "",
                    style: _titleStyle,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (gameName?.split(' ').length == 2)
                    Text(
                      gameName!.split(' ')[1].toUpperCase(),
                      style: _titleStyle,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            SizedBox(width: 10), // Add some spacing
            gameImage != null && gameImage!.isNotEmpty
                ? Image.network(
              gameImage!,
              height: 140,
              width: 140,
              fit: BoxFit.contain, // Changed to contain to avoid cropping important parts
              errorBuilder: (context, error, stackTrace) => Container(
                height: 140,
                width: 140,
                color: Colors.grey[300],
                child: Icon(
                  Icons.image_not_supported,
                  color: Colors.grey,
                  size: 50,
                ),
              ),
              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 140,
                  width: 140,
                  child: Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
            )
                : SizedBox(
              height: 140,
              width: 140,
              child: Icon(Icons.image, size: 50, color: Colors.grey[400]), // Placeholder
            ),
          ],
        ),
      ],
    );
  }
}
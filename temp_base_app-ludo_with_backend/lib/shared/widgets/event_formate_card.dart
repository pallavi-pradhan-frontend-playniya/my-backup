import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class EventCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback onMoreInfoPressed;
  final VoidCallback onPlayPressed;

  const EventCard({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.onMoreInfoPressed,
    required this.onPlayPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 18, right: 18),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0x24418996),
              borderRadius: BorderRadius.circular(30),
            ),
            width: double.infinity,
            height: MediaQuery.of(context).size.height / 4.3,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2,
                  height: MediaQuery.of(context).size.height / 5.2,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(imagePath, fit: BoxFit.fill),
                  ),
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Column(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.whiteColor,
                        ),
                        textAlign: TextAlign.center,
                        softWrap: true,
                      ),
                    //  const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: onMoreInfoPressed,
                        child: const Center(
                          child: Text(
                            "Check More Info.",
                            style: TextStyle(
                              color: AppColors.yellow,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 10,
            right: 10,
            child: ElevatedButton(
              onPressed: onPlayPressed,
              child: const Text(
                "Play",
                style: TextStyle(
                  color: AppColors.green,
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

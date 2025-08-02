import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GreetingSection extends StatelessWidget {
   final String userName;
   final String? avatarUrl;
   const GreetingSection({
     super.key,
     required this.userName,
     this.avatarUrl,
   });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LEFT SIDE: Greeting Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "HELLO,",
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Signika',
                    fontSize: 24,
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w400,
                    height: 1.0,
                    letterSpacing: 0.96,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "JOHN DOE!",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Signika',
                    fontSize: 37,
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w700,
                    height: 1.0,
                    letterSpacing: 1.48,
                  ),
                ),
              ],
            ),
          ),

          // RIGHT SIDE: Image
          Padding(
            padding: const EdgeInsets.only(right: 18.0),
            child: Image.asset(
              'assets/home_screen_image/avatargril.png',
              width: 80,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
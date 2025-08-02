import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TrustedByPeople extends StatelessWidget {
   final String? topText;
   final String? bottomText;
   const TrustedByPeople({
     super.key,
     this.topText,
     this.bottomText,
   });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            topText ?? "Trusted by people",
            style: const TextStyle(
              fontFamily: 'Signika',
              fontSize: 25,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              letterSpacing: 1,
            ),
          ),
          Text(
            bottomText ?? "WORLDWIDE!",
            style: const TextStyle(
              fontFamily: 'Signika',
              fontSize: 50,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }
}
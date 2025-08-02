import 'package:flutter/material.dart';

class MatchCustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final Color? bgColor;
  final Color textColor;

  const MatchCustomButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(

        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 32),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'MyCustomFont',
            fontSize: 25,
            color: textColor,
            shadows: const [
              Shadow(
                offset: Offset(1, 2),
                blurRadius: 2,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

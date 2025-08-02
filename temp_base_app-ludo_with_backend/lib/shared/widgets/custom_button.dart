import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;

  const CustomButton({required this.onPressed, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 215,
      height: 47,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF418996),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(60),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontFamily: "Poppins",
            fontSize: 16,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.76,
          ),
        ),
      ),
    );
  }
}

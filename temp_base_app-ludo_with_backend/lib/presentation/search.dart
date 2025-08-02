import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CostomSearchBar extends StatelessWidget {
  const CostomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF4B9DAF), // teal background from image
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.white),
          const SizedBox(width: 8),
          const Expanded(
            child: TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search games',
                hintStyle: TextStyle(color: Colors.black),
                border: InputBorder.none,
              ),
              cursorColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

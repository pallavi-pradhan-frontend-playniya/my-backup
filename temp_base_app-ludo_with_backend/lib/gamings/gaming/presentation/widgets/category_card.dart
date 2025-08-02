import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String category;
  final bool isExpanded;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 372.9,
        height: 68.2,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13.2),
          border: Border.all(
            color: isExpanded ? const Color(0xFF964141) : Colors.transparent,
            width: 2.6,
          ),
          gradient: const LinearGradient(
            colors: [Color.fromRGBO(80, 68, 134, 0.98), Color(0xFF131020)],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              category,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'Signika',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            Icon(
              isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}

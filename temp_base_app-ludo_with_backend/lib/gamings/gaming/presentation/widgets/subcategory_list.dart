import 'package:flutter/material.dart';

class SubcategoryList extends StatelessWidget {
  final List<String> subItems;

  const SubcategoryList({super.key, required this.subItems});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 348,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color.fromRGBO(150, 65, 65, 0.47),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: subItems.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              item,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'Signika',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

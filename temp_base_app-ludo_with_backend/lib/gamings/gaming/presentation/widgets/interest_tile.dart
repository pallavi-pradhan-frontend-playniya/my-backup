import 'package:flutter/material.dart';

import '../../domain/topic.dart';


class TopicTile extends StatelessWidget {
  final Topic topic;
  final VoidCallback onTap;

  const TopicTile({super.key, required this.topic, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final selected = topic.isSelected;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: selected ? 366.3 : 300,
          height: selected ? 86.9 : 50,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color.fromRGBO(80, 68, 134, 0.98),
                Color(0xFF131020),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(selected ? 15.4 : 14),
            border: Border.all(
              color:
              selected ? const Color(0xFF964141) : const Color(0xFF418996),
              width: selected ? 3 : 2,
            ),
          ),
          child: Center(
            child: Text(
              topic.title,
              style: TextStyle(
                color: Colors.white,
                fontSize: selected ? 18 : 16,
                fontWeight:
                selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

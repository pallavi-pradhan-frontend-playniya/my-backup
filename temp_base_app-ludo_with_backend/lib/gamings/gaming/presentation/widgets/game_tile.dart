import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';


class GameTile extends StatelessWidget {
  final String gameName;
  final bool isSelected;
  final VoidCallback onTap;

  const GameTile({
    Key? key,
    required this.gameName,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: isSelected ? 178 : 164,
        height: isSelected ? 77 : 71,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isSelected
                ? [Color(0xFF418996), Color(0xFF274B6D)]
                : [Color(0xFF131020), Color.fromRGBO(80, 68, 134, 0.98)],
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? Colors.white : AppColors.primaryBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          gameName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

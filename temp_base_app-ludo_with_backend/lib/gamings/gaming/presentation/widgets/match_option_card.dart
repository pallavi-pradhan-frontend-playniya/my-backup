
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../data/service/models/match_options_model.dart';

class MatchOptionCard extends StatelessWidget {
  final ListElement matchOption;
  final Function(ListElement) onPlay;

  const MatchOptionCard({
    Key? key,
    required this.matchOption,
    required this.onPlay,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isFree = matchOption.bettingAmount == 0;

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF418996), Color(0xFF504486)], // Consider defining in AppColors
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 3,
              offset: Offset(0, 2),
            )
          ]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded( // To prevent overflow if text is long
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min, // Important for Row inside Expanded
                    children: [
                      Icon(Icons.flash_on_outlined, color: AppColors.whiteColor, size: 16),
                      SizedBox(width: 5),
                      Text(
                        matchOption.activeRoomCount > 10 ? "Trending".tr() : "Active".tr(),
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  isFree ? "FREE".tr() : "${"WIN".tr()} ₹${matchOption.winningAmount}",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.whiteColor,
                    shadows: [
                      Shadow(
                        blurRadius: 4,
                        color: Color(0xFF30294F), // Consider defining in AppColors
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.person, color: AppColors.whiteColor.withOpacity(0.8), size: 18),
                    SizedBox(width: 4),
                    Text(
                      "${matchOption.numberOfPlayers} ${"players".tr()}",
                      style: TextStyle(color: AppColors.whiteColor.withOpacity(0.8), fontSize: 12),
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.people_outline, color: AppColors.whiteColor.withOpacity(0.8), size: 18),
                    SizedBox(width: 4),
                    Text(
                      "${"Min:".tr()} ${matchOption.minimumPlayers}",
                      style: TextStyle(color: AppColors.whiteColor.withOpacity(0.8), fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 10), // Spacing before button column
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF30294F), // Consider defining in AppColors
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                onPressed: () => onPlay(matchOption),
                child: Text(
                  "PLAY".tr(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: AppColors.whiteColor,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                isFree ? "Free Entry".tr() : "${"Entry".tr()} ₹${matchOption.bettingAmount}",
                style: TextStyle(fontSize: 10, color: AppColors.whiteColor.withOpacity(0.9), fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

